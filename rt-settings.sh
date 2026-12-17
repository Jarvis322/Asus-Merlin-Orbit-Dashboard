#!/bin/sh
# Settings actions for the router dashboard. Sourced by rt-dashboard.sh.
# A request arrives as a hex string holding "id|verb|arg|arg". Every argument
# is validated here, because this is where it reaches nvram and iptables.

RESULT="/www/user/rtdash-result.htm"
LOGVIEW="/www/user/rtdash-log.htm"
BLOCKFILE="${DIR}/blocked"
SCHEDFILE="${DIR}/schedules"
BLOCK_SIG="/tmp/.rtdash-blocks"
ZAPRET_INIT="/opt/zapret/init.d/sysv/zapret"
KNOWN="${DIR}/known"
# The first mounted USB disk, preferring the one that already holds our data.
usb_root() {
	for d in $(awk '$1 ~ /^\/dev\// && $2 ~ /^\/tmp\/mnt\/[^\/]+$/ {print $2}' /proc/mounts); do
		[ -d "$d/rtdash" ] && { echo "$d"; return; }
	done
	for d in $(awk '$1 ~ /^\/dev\// && $2 ~ /^\/tmp\/mnt\/[^\/]+$/ {print $2}' /proc/mounts); do
		[ -w "$d" ] && { echo "$d"; return; }
	done
}
USB="$(usb_root)"
if [ -n "$USB" ]; then DATA_DIR="${USB}/rtdash"; else DATA_DIR="/tmp/rtdash"; fi
DEVDB="${DATA_DIR}/devices.db"
CURRENT="/tmp/.rtdash-current"
SPEEDFILE="${DIR}/speedtests"
CHAIN="RTDASH_BLOCK"
CAKE_CTL="/jffs/scripts/bufferbloat-control.sh"
CAKE_RATE="/jffs/scripts/cake-lite.rate"
CAKE_OFF="/jffs/scripts/cake-lite.disabled"
FULL_BACKUP="/jffs/scripts/backupmon.sh"
WIFIQR="/www/user/rtdash-wifi.htm"
NOTIFYCONF="${DIR}/notify"
NOTIFIED="${DIR}/notified"
HOSTS_USER="/opt/zapret/ipset/zapret-hosts-user.txt"
HOSTS_EXCLUDE="/opt/zapret/ipset/zapret-hosts-user-exclude.txt"

# Wi-Fi radios, one "unit|main interface|band id|nvram prefix" entry per line.
# Driver interfaces are wl0/wl1 on some models and eth1/eth5/... on others, so
# the unit is the position in wl_ifnames and names come from nvram. Some keep
# the main network on wlN, others on wlN.1 (wlN itself then carries a hashed
# placeholder SSID), and tri-band models may have two 5 GHz radios.
radio_list() {
	n5=0; unit=-1
	for phys in $(nvram get wl_ifnames); do
		unit=$((unit + 1))
		case "$(nvram get "wl${unit}_nband")" in
			2) id="2.4" ;;
			1) n5=$((n5 + 1)); [ "$n5" -eq 1 ] && id="5" || id="5-$n5" ;;
			4) id="6" ;;
			*) continue ;;
		esac
		prefix="wl${unit}"; ifc="$phys"
		base_ssid="$(nvram get "${prefix}_ssid")"
		if [ -z "$base_ssid" ] || { [ "${#base_ssid}" -eq 32 ] && ! echo "$base_ssid" | grep -q '[^0-9A-Fa-f]'; }; then
			if [ -n "$(nvram get "${prefix}.1_ssid")" ]; then
				prefix="${prefix}.1"
				ifc="$(nvram get "${prefix}_ifname")"; [ -n "$ifc" ] || ifc="$prefix"
			fi
		fi
		echo "${unit}|${ifc}|${id}|${prefix}"
	done
}
main_ifaces() { radio_list | awk -F'|' '{print $2}'; }
# The driver interface of a radio, for channel and temperature commands.
radio_if() { n="$(nvram get "wl$1_ifname")"; echo "${n:-wl$1}"; }
band_label() { case "$1" in 2.4) echo "2.4 GHz" ;; 5) echo "5 GHz" ;; 6) echo "6 GHz" ;; 5-*) echo "5 GHz-${1#5-}" ;; esac; }

# Temperatures in °C. Older ARM models report the Wi-Fi sensor as a raw value.
temps_json() {
	cpu=""
	raw="$(cat /sys/class/thermal/thermal_zone0/temp 2>/dev/null)"
	[ -n "$raw" ] && { [ "$raw" -gt 1000 ] && cpu=$((raw / 1000)) || cpu="$raw"; }
	[ -n "$cpu" ] || cpu="$(sed -n 's/[^0-9]*\([0-9][0-9]*\).*/\1/p' /proc/dmu/temperature 2>/dev/null | head -1)"
	list=""
	for entry in $(radio_list); do
		n="${entry%%|*}"; rest="${entry#*|}"; rest="${rest#*|}"; bid="${rest%%|*}"
		c="$(wl -i "$(radio_if "$n")" phy_tempsense 2>/dev/null | awk '$1 ~ /^[0-9]+$/ {print $1; exit}')"
		[ -n "$c" ] || continue
		[ -r /proc/dmu/temperature ] && c=$((c / 2 + 20))
		[ "$c" -gt 0 ] && [ "$c" -lt 130 ] || continue
		list="${list}${list:+,}{\"id\":\"${bid}\",\"c\":${c}}"
	done
	printf '{"cpu":%s,"radios":[%s]}' "${cpu:-null}" "$list"
}

# Merlin checks for new firmware itself; this only reports what it found.
firmware_latest() { nvram get webs_state_info | sed 's/_/./; s/_/./'; }
firmware_json() {
	[ "$(nvram get webs_state_flag)" = "1" ] && available=true || available=false
	[ "$(nvram get firmware_check_enable)" = "0" ] && checks=false || checks=true
	printf '{"current":"%s","latest":"%s","available":%s,"checks":%s}' \
		"$(json_str "$(nvram get firmver | tr -d .).$(nvram get buildno)_$(nvram get extendno)")" "$(json_str "$(firmware_latest)")" "$available" "$checks"
}

vpn_entry() { # $1=type $2=role $3=number $4=name $5=state $6=peers
	printf '{"type":"%s","role":"%s","id":%s,"name":"%s","state":"%s","peers":%s}' "$1" "$2" "$3" "$(json_str "$4")" "$5" "${6:-null}"
}

# Peers that completed a handshake in the last three minutes.
wg_peers() { # $1=interface
	wg show "$1" latest-handshakes 2>/dev/null | awk -v now="$(date +%s)" '$2 > 0 && now - $2 < 180 {n++} END {print n + 0}'
}

# Only tunnels that are switched on are listed.
vpn_json() {
	out=""
	for i in 1 2 3 4 5; do
		case "$(nvram get "vpn_client${i}_state")" in
			1) st=connecting ;; 2) st=up ;; -1) st=error ;; *) continue ;;
		esac
		out="${out}${out:+,}$(vpn_entry openvpn client "$i" "$(nvram get "vpn_client${i}_desc")" "$st" null)"
	done
	for i in 1 2; do
		case "$(nvram get "vpn_server${i}_state")" in
			1) st=connecting ;; 2) st=up ;; -1) st=error ;; *) continue ;;
		esac
		peers="$(awk -F, '$1 == "CLIENT_LIST" {n++} END {print n + 0}' "/etc/openvpn/server${i}/status" 2>/dev/null)"
		out="${out}${out:+,}$(vpn_entry openvpn server "$i" "" "$st" "$peers")"
	done
	for i in 1 2 3 4 5; do
		[ "$(nvram get "wgc${i}_enable")" = "1" ] || continue
		[ "$(wg_peers "wgc${i}")" -gt 0 ] && st=up || st=down
		out="${out}${out:+,}$(vpn_entry wireguard client "$i" "$(nvram get "wgc${i}_desc")" "$st" null)"
	done
	if [ "$(nvram get wgs1_enable)" = "1" ]; then
		ip link show wgs1 >/dev/null 2>&1 && st=up || st=down
		out="${out}${out:+,}$(vpn_entry wireguard server 1 "" "$st" "$(wg_peers wgs1)")"
	fi
	printf '[%s]' "$out"
}

system_json() { printf '{"temp":%s,"firmware":%s,"vpn":%s}' "$(temps_json)" "$(firmware_json)" "$(vpn_json)"; }

# What this particular router and its add-ons can do. The page hides the rest.
caps_json() {
	[ -x "$CAKE_CTL" ] && c_cake=true || c_cake=false
	[ -x "$ZAPRET_INIT" ] && c_zapret=true || c_zapret=false
	which ether-wake >/dev/null 2>&1 && c_wake=true || c_wake=false
	[ -f "$FULL_BACKUP" ] && c_full=true || c_full=false
	[ -x "$BACKUP_SCRIPT" ] && c_zbackup=true || c_zbackup=false
	[ -n "$USB" ] && c_usb=true || c_usb=false
	which curl >/dev/null 2>&1 && c_curl=true || c_curl=false
	printf '{"cake":%s,"zapret":%s,"wake":%s,"fullBackup":%s,"zapretBackup":%s,"usb":%s,"notify":%s}' "$c_cake" "$c_zapret" "$c_wake" "$c_full" "$c_zbackup" "$c_usb" "$c_curl"
}

result() { # $1=true|false $2=message
	printf '{"id":"%s","ok":%s,"message":"%s"}\n' "$REQ_ID" "$1" "$(json_str "$2")" > "$RESULT"
	logger -t "$ADDON" "$2"
}
fail() { result false "$1"; return 1; }

# "aabbccddeeff" -> "AA:BB:CC:DD:EE:FF", empty output if malformed
to_mac() {
	echo "$1" | grep -qE '^[0-9a-fA-F]{12}$' || return 1
	echo "$1" | tr 'a-f' 'A-F' | sed 's/../&:/g; s/:$//'
}

valid_ipv4() {
	echo "$1" | grep -qE '^([0-9]{1,3}\.){3}[0-9]{1,3}$' || return 1
	for octet in $(echo "$1" | tr '.' ' '); do [ "$octet" -le 255 ] || return 1; done
}

reserved_ip() { # $1=MAC
	nvram get dhcp_staticlist | tr '<' '\n' | awk -F'>' -v m="$1" 'toupper($1)==m{print $2; exit}'
}

is_blocked() { grep -qx "$1" "$BLOCKFILE" 2>/dev/null; }

# Hours and minutes as a plain number: "0705" -> 705
hhmm() { echo "$1" | sed 's/^0*//; s/^$/0/'; }

# A window that ends before it starts runs past midnight.
schedule_active() { # $1=start $2=end $3=days (1=Mon .. 7=Sun)
	now="$(hhmm "$(date +%H%M)")"; start="$(hhmm "$1")"; end="$(hhmm "$2")"
	today="$(date +%u)"; yesterday=$(( (today + 5) % 7 + 1 ))
	case "$3" in *"$today"*) today_ok=1 ;; *) today_ok=0 ;; esac
	case "$3" in *"$yesterday"*) yesterday_ok=1 ;; *) yesterday_ok=0 ;; esac
	if [ "$start" -lt "$end" ]; then
		[ "$today_ok" = 1 ] && [ "$now" -ge "$start" ] && [ "$now" -lt "$end" ]
	else
		{ [ "$today_ok" = 1 ] && [ "$now" -ge "$start" ]; } || { [ "$yesterday_ok" = 1 ] && [ "$now" -lt "$end" ]; }
	fi
}

schedule_line() { grep "^$1|" "$SCHEDFILE" 2>/dev/null | head -1; }

schedule_json() { # $1=MAC
	line="$(schedule_line "$1")"
	[ -n "$line" ] || { printf 'null'; return; }
	start="$(echo "$line" | cut -d'|' -f2)"; end="$(echo "$line" | cut -d'|' -f3)"; days="$(echo "$line" | cut -d'|' -f4)"
	schedule_active "$start" "$end" "$days" && active=true || active=false
	printf '{"start":"%s","end":"%s","days":"%s","active":%s}' "$start" "$end" "$days" "$active"
}

blocked_now() {
	cat "$BLOCKFILE" 2>/dev/null
	paused_now
	while IFS='|' read -r mac start end days; do
		[ -n "$mac" ] && schedule_active "$start" "$end" "$days" && echo "$mac"
	done < "$SCHEDFILE" 2>/dev/null
}

apply_blocks() {
	prune_paused
	macs="$(blocked_now | sort -u)"
	chain_ok=0
	iptables -C FORWARD -j "$CHAIN" 2>/dev/null && chain_ok=1
	# Runs every minute while schedules exist, so do nothing when nothing changed.
	[ "$chain_ok" = 1 ] && [ "$macs" = "$(cat "$BLOCK_SIG" 2>/dev/null)" ] && return
	iptables -N "$CHAIN" 2>/dev/null
	iptables -F "$CHAIN"
	for mac in $macs; do
		iptables -A "$CHAIN" -i br+ -m mac --mac-source "$mac" -j DROP
	done
	[ "$chain_ok" = 1 ] || iptables -I FORWARD -j "$CHAIN"
	printf '%s' "$macs" > "$BLOCK_SIG"
	# Accelerated connections skip iptables until the flow cache is flushed.
	fc flush >/dev/null 2>&1
}

# Cron only runs while at least one schedule exists.
sync_cron() {
	if [ -s "$SCHEDFILE" ] || [ -s "$PAUSEFILE" ]; then cru a rtdash "* * * * * $SELF blocks"; else cru d rtdash 2>/dev/null; fi
}

set_name() { # $1=MAC $2=name (empty removes the custom name)
	case "$2" in *'<'*|*'>'*|*'"'*|*'\'*) fail "The name contains a character that is not allowed"; return ;; esac
	old="$(nvram get custom_clientlist | tr '<' '\n' | awk -F'>' -v m="$1" 'toupper($2)==m{print; exit}')"
	rest="$(nvram get custom_clientlist | tr '<' '\n' | awk -F'>' -v m="$1" 'NF>1 && toupper($2)!=m' | tr '\n' '<' | sed 's/<$//')"
	if [ -n "$2" ]; then
		# Keep the icon and group fields of an existing entry.
		tail_fields="$(echo "$old" | cut -s -d'>' -f3-)"
		entry="$2>$1>${tail_fields:-0>0>>>>>}"
		rest="${rest}${rest:+<}${entry}"
	fi
	nvram set custom_clientlist="$rest"
	nvram commit
	result true "Device name saved"
}

set_ip() { # $1=MAC $2=IP (empty removes the reservation)
	list="$(nvram get dhcp_staticlist | tr '<' '\n' | awk -F'>' -v m="$1" 'NF>1 && toupper($1)!=m{printf "<%s", $0}')"
	if [ -n "$2" ]; then
		valid_ipv4 "$2" || { fail "That is not a valid IP address"; return; }
		lan="$(nvram get lan_ipaddr)"
		[ "${2%.*}" = "${lan%.*}" ] || { fail "The address must start with ${lan%.*}."; return; }
		last="${2##*.}"
		[ "$last" -ge 2 ] && [ "$last" -le 254 ] && [ "$2" != "$lan" ] || { fail "That address cannot be assigned"; return; }
		echo "$list" | tr '<' '\n' | awk -F'>' -v ip="$2" '$2==ip{found=1} END{exit !found}' && { fail "Another device already has $2 reserved"; return; }
		list="${list}<$1>$2>>"
		nvram set dhcp_static_x=1
	fi
	nvram set dhcp_staticlist="$list"
	nvram commit
	service restart_dnsmasq >/dev/null 2>&1
	if [ -n "$2" ]; then result true "Reserved $2. The device uses it after it reconnects."
	else result true "Reservation removed"; fi
}

set_block() { # $1=MAC $2=0|1
	touch "$BLOCKFILE"
	sed -i "/^$1\$/d" "$BLOCKFILE"
	[ "$2" = "1" ] && echo "$1" >> "$BLOCKFILE"
	apply_blocks
	if [ "$2" = "1" ]; then result true "Internet blocked for this device"
	else result true "Internet restored for this device"; fi
}

set_schedule() { # $1=MAC $2=start HHMM $3=end HHMM $4=days
	echo "$2" | grep -qE '^([01][0-9]|2[0-3])[0-5][0-9]$' && echo "$3" | grep -qE '^([01][0-9]|2[0-3])[0-5][0-9]$' \
		|| { fail "Use times between 00:00 and 23:59"; return; }
	echo "$4" | grep -qE '^[1-7]{1,7}$' || { fail "Pick at least one day"; return; }
	[ "$2" != "$3" ] || { fail "Start and end time must differ"; return; }
	touch "$SCHEDFILE"
	sed -i "/^$1|/d" "$SCHEDFILE"
	echo "$1|$2|$3|$4" >> "$SCHEDFILE"
	sync_cron; apply_blocks
	result true "Schedule saved"
}

clear_schedule() { # $1=MAC
	[ -f "$SCHEDFILE" ] && sed -i "/^$1|/d" "$SCHEDFILE"
	sync_cron; apply_blocks
	result true "Schedule removed"
}

set_zapret_mode() { # $1=none|hostlist|autohostlist
	case "$1" in none|hostlist|autohostlist) ;; *) fail "Unknown mode"; return ;; esac
	[ -x "$ZAPRET_INIT" ] || { fail "Zapret is not installed"; return; }
	conf="/opt/zapret/config"
	cp -p "$conf" "${DIR}/zapret-config.before-mode"
	sed -i "s/^MODE_FILTER=.*/MODE_FILTER=$1/" "$conf"
	"$ZAPRET_INIT" restart >/dev/null 2>&1
	sleep 4
	if ! pidof nfqws >/dev/null; then
		cp -p "${DIR}/zapret-config.before-mode" "$conf"
		"$ZAPRET_INIT" restart >/dev/null 2>&1
		fail "Zapret did not start with that mode, so the old setting was restored"
		return
	fi
	result true "Zapret mode changed"
}

valid_port() { # single port or "a:b" range
	echo "$1" | grep -qE '^[0-9]{1,5}(:[0-9]{1,5})?$' || return 1
	for p in $(echo "$1" | tr ':' ' '); do [ "$p" -ge 1 ] && [ "$p" -le 65535 ] || return 1; done
}

forward_add() { # $1=name $2=external port $3=LAN IP $4=LAN port $5=TCP|UDP|BOTH
	echo "$1" | grep -qE '^[A-Za-z0-9 ._-]{1,24}$' || { fail "Name: letters, numbers, spaces, dot, dash (up to 24)"; return; }
	valid_port "$2" || { fail "The external port is not valid"; return; }
	valid_port "$4" || { fail "The internal port is not valid"; return; }
	case "$5" in TCP|UDP|BOTH) ;; *) fail "Pick TCP, UDP or both"; return ;; esac
	valid_ipv4 "$3" || { fail "That is not a valid IP address"; return; }
	lan="$(nvram get lan_ipaddr)"
	[ "${3%.*}" = "${lan%.*}" ] && [ "$3" != "$lan" ] || { fail "The address must be a device on ${lan%.*}.x"; return; }
	rules="$(nvram get vts_rulelist)"
	echo "$rules" | tr '<' '\n' | awk -F'>' -v e="$2" -v p="$5" 'NF>=5 && $2==e && ($5==p || $5=="BOTH" || p=="BOTH"){f=1} END{exit !f}' \
		&& { fail "Port $2 is already forwarded"; return; }
	nvram set vts_rulelist="${rules}<$1>$2>$3>$4>$5>"
	nvram set vts_enable_x=1
	nvram commit
	service restart_firewall >/dev/null 2>&1
	sleep 8
	result true "Port $2 is now forwarded to $3"
}

forward_delete() { # $1=position, counted from 1
	echo "$1" | grep -qE '^[0-9]{1,3}$' || { fail "Unknown rule"; return; }
	rules="$(nvram get vts_rulelist | tr '<' '\n' | awk -F'>' -v n="$1" 'NF>=5{c++; if (c!=n) printf "<%s", $0}')"
	nvram set vts_rulelist="$rules"
	[ -n "$rules" ] || nvram set vts_enable_x=0
	nvram commit
	service restart_firewall >/dev/null 2>&1
	sleep 8
	result true "Port forwarding rule removed"
}

wake_device() { # $1=MAC
	ether-wake -b -i br0 "$1" >/dev/null 2>&1 || { fail "The wake-up signal could not be sent"; return; }
	result true "Wake-up signal sent. The device can take a minute to appear."
}

forget_device() { # $1=MAC
	[ -f "$DEVDB" ] && sed -i "/^$1|/d" "$DEVDB"
	result true "Device removed from the list"
}

# Remembers every device ever seen: MAC|ip|network|first seen|last seen
update_device_db() {
	mkdir -p "$DATA_DIR"; touch "$DEVDB"
	awk -F'|' -v now="$(date +%s)" '
		FNR == NR { cip[$1] = $2; cnet[$1] = $3; next }
		{
			if ($1 in cip) {
				seen[$1] = 1; last = $5
				if (now - last >= 300 || cip[$1] != $2 || cnet[$1] != $3) last = now
				print $1 "|" cip[$1] "|" cnet[$1] "|" $4 "|" last
			} else print
		}
		END { for (m in cip) if (!(m in seen)) print m "|" cip[m] "|" cnet[m] "|" now "|" now }
	' "$CURRENT" "$DEVDB" > "${DEVDB}.tmp"
	cmp -s "${DEVDB}.tmp" "$DEVDB" && rm -f "${DEVDB}.tmp" || mv -f "${DEVDB}.tmp" "$DEVDB"
}

offline_json() {
	out=""
	sort -t'|' -k5 -nr "$DEVDB" 2>/dev/null | head -40 | while IFS='|' read -r mac ip network first last; do
		case "$seen" in *" $mac "*) continue ;; esac
		printf '%s{"mac":"%s","name":"%s","ip":"%s","network":"%s","last":%s}' "${out:+,}" "$mac" "$(json_str "$(device_name "$mac")")" "$ip" "$(json_str "$network")" "${last:-0}"
		out=1
	done
}

trust_device() { # $1=MAC
	grep -qix "$1" "$KNOWN" 2>/dev/null || echo "$1" >> "$KNOWN"
	result true "Device marked as known"
}

log_speed() { # $1=down $2=up $3=ping
	for v in "$1" "$2" "$3"; do echo "$v" | grep -qE '^[0-9]{1,5}(\.[0-9])?$' || { fail "Invalid speed result"; return; }; done
	echo "$(date +%s)|$1|$2|$3" >> "$SPEEDFILE"
	tail -n 30 "$SPEEDFILE" > "${SPEEDFILE}.tmp" && mv -f "${SPEEDFILE}.tmp" "$SPEEDFILE"
	result true "Speed test saved"
}

set_wifi() { # $1=radio 0-2 $2=chanspec, 0 for automatic
	radio_list | awk -F'|' -v u="$1" '$1 == u {f = 1} END {exit !f}' || { fail "Unknown radio"; return; }
	rif="$(radio_if "$1")"
	if [ "$2" != "0" ]; then
		wl -i "$rif" chanspecs | awk '{print $1}' | grep -qx -- "$2" || { fail "The radio does not support channel $2"; return; }
	fi
	case "$2" in
		0) bw=0 ;; */160) bw=5 ;; */80) bw=3 ;; *l|*u) bw=2 ;; *) bw=1 ;;
	esac
	old_spec="$(nvram get "wl$1_chanspec")"
	old_bw="$(nvram get "wl$1_bw")"
	nvram set "wl$1_chanspec=$2"
	nvram set "wl$1_bw=$bw"
	nvram commit
	service restart_wireless >/dev/null 2>&1
	# DFS channels listen for radar for about a minute before transmitting.
	sleep 20
	waited=20
	while [ "$(wl -i "$rif" isup 2>/dev/null)" != "1" ] && [ "$waited" -lt 120 ]; do
		sleep 5; waited=$((waited + 5))
	done
	if [ "$(wl -i "$rif" isup 2>/dev/null)" != "1" ]; then
		nvram set "wl$1_chanspec=$old_spec"
		nvram set "wl$1_bw=$old_bw"
		nvram commit
		service restart_wireless >/dev/null 2>&1
		fail "The radio did not come up, so the old channel was restored"
		return
	fi
	result true "Wi-Fi is now on channel $(wl -i "$rif" chanspec | awk '{print $1}')"
}

# The TLS name of the public resolvers that can be used encrypted.
dot_host() {
	case "$1" in
		8.8.8.8|8.8.4.4) echo dns.google ;;
		1.1.1.1|1.0.0.1) echo cloudflare-dns.com ;;
		9.9.9.9|149.112.112.112) echo dns.quad9.net ;;
		*) return 1 ;;
	esac
}

# Puts the upload limit back on the uplink when it is missing, for example after
# a reconnect that applied it before the PPP link was up again.
cake_keep() {
	[ -x "$CAKE_CTL" ] && [ ! -f "$CAKE_OFF" ] && [ -s "$CAKE_RATE" ] || return 0
	wp="$(wan_prefix)"
	[ "$(nvram get "${wp}_state_t")" = 2 ] || return 0
	up="$(nvram get "${wp}_pppoe_ifname")"; [ -n "$up" ] || up="$(nvram get "${wp}_ifname")"
	ip link show "$up" >/dev/null 2>&1 || return 0
	tc qdisc show dev "$up" 2>/dev/null | grep -q cake && return 0
	"$CAKE_CTL" enable "$(cat "$CAKE_RATE")" >/dev/null 2>&1
}

restart_wan() {
	service "restart_wan_if 0" >/dev/null 2>&1
	sleep 20
	i=0
	while [ "$(nvram get "$(wan_prefix)_state_t")" != 2 ] && [ "$i" -lt 15 ]; do sleep 2; i=$((i + 1)); done
	sleep 3
	cake_keep
}

set_dot() { # $1=0|1 $2=primary $3=secondary
	rules=""
	if [ "$1" = 1 ]; then
		for ip in $2 $3; do rules="${rules}<${ip}>853>$(dot_host "$ip")>"; done
		nvram set dnspriv_profile=1
		nvram set "dnspriv_rulelist=$rules"
	fi
	nvram set "dnspriv_enable=$1"
	nvram commit
	service restart_stubby >/dev/null 2>&1
}

set_dns() { # $1=primary or "auto" $2=secondary (may be empty) $3=1 to encrypt
	dot=0
	if [ "$1" = "auto" ]; then
		enable=1; first=""; second=""
	else
		enable=0; first="$1"; second="$2"
		valid_ipv4 "$first" || { fail "The first DNS address is not valid"; return; }
		[ -z "$second" ] || valid_ipv4 "$second" || { fail "The second DNS address is not valid"; return; }
	fi
	if [ "$3" = 1 ]; then
		which stubby >/dev/null 2>&1 || { fail "This firmware cannot encrypt DNS"; return; }
		dot_host "$first" >/dev/null && { [ -z "$second" ] || dot_host "$second" >/dev/null; } || { fail "Encrypted DNS works with Google, Cloudflare or Quad9"; return; }
		dot=1
	fi
	for p in wan0 wan; do
		nvram set "${p}_dnsenable_x=$enable"
		nvram set "${p}_dns1_x=$first"
		nvram set "${p}_dns2_x=$second"
	done
	set_dot "$dot" "$first" "$second"
	restart_wan
	# Some providers block port 853, which would leave the network without names.
	if [ "$dot" = 1 ] && ! nslookup example.com 127.0.0.1 >/dev/null 2>&1; then
		set_dot 0
		restart_wan
		fail "Encrypted DNS did not answer, so it was turned off again"
		return
	fi
	result true "DNS saved. The internet connection was restarted."
}
set_cake() { # $1=upload limit in Mbit/s, 0 turns it off
	echo "$1" | grep -qE '^[0-9]{1,4}$' || { fail "Enter a number"; return; }
	[ -x "$CAKE_CTL" ] || { fail "The CAKE script is not installed"; return; }
	if [ "$1" -eq 0 ]; then
		"$CAKE_CTL" disable >/dev/null 2>&1
		result true "Upload limit is off"
	else
		[ "$1" -ge 10 ] && [ "$1" -le 2000 ] || { fail "Use a value between 10 and 2000"; return; }
		"$CAKE_CTL" enable "${1}mbit" >/dev/null 2>&1
		result true "Upload limit set to $1 Mbit/s"
	fi
}

show_log() {
	tail -n 150 /tmp/syslog.log | sed 's/</(/g; s/>/)/g' > "$LOGVIEW"
	result true "Log loaded"
}

# Writes the join-this-network QR text to a file that deletes itself after 30
# seconds. The password never goes into the result message or the log.
wifi_qr() { # $1=24|5|6
	case "$1" in 24) want="2.4" ;; 5|6|5-[2-9]) want="$1" ;; *) fail "Unknown band"; return ;; esac
	ifc="$(radio_list | awk -F'|' -v b="$want" '$3 == b {print $4; exit}')"
	[ -n "$ifc" ] || { fail "Unknown band"; return; }
	ssid="$(nvram get "${ifc}_ssid")"
	psk="$(nvram get "${ifc}_wpa_psk")"
	auth="$(nvram get "${ifc}_auth_mode_x")"
	write_wifi_qr "$ssid" "$auth" "$psk" "$(nvram get "${ifc}_closed")"
}

write_wifi_qr() { # $1=ssid $2=auth mode $3=password $4=1 when hidden
	ssid="$1"; auth="$2"; psk="$3"
	[ -n "$ssid" ] || { fail "That network is not set up"; return; }
	case "$auth" in
		open) type="nopass"; psk="" ;;
		sae)  type="SAE" ;;
		*)    [ -n "$psk" ] || { fail "That network has no password"; return; }; type="WPA" ;;
	esac
	hidden=false; [ "$4" = "1" ] && hidden=true
	e_ssid="$(printf '%s' "$ssid" | sed 's/[\\;,:"]/\\&/g')"
	e_psk="$(printf '%s' "$psk" | sed 's/[\\;,:"]/\\&/g')"
	text="WIFI:T:${type};S:${e_ssid};P:${e_psk};"
	[ "$hidden" = true ] && text="${text}H:true;"
	text="${text};"
	printf '{"ssid":"%s","password":"%s","qr":"%s"}\n' "$(json_str "$ssid")" "$(json_str "$psk")" "$(json_str "$text")" > "$WIFIQR"
	( sleep 30; rm -f "$WIFIQR" ) >/dev/null 2>&1 &
	result true "Wi-Fi details ready"
}

# Site lists for Zapret. The domain is checked strictly because it lands in a
# file nfqws reads. Zapret restarts so the change applies; a failed start rolls
# the file back.
zapret_list() { # $1=user|exclude $2=add|del $3=domain
	case "$1" in
		user)    file="$HOSTS_USER" ;;
		exclude) file="$HOSTS_EXCLUDE" ;;
		*)       fail "Unknown list"; return ;;
	esac
	domain="$(printf '%s' "$3" | tr 'A-Z' 'a-z')"
	if [ "${#domain}" -gt 253 ] || ! echo "$domain" | grep -qE '^([a-z0-9]([a-z0-9-]{0,61}[a-z0-9])?\.)+[a-z0-9-]{2,63}$'; then
		fail "Enter a domain such as example.com"; return
	fi
	[ -f "$file" ] || { fail "The list file is missing"; return; }
	grep -qxF "$domain" "$file" && present=1 || present=0
	case "$2" in
		add) [ "$present" = 0 ] || { fail "$domain is already in the list"; return; } ;;
		del) [ "$present" = 1 ] || { fail "$domain is not in the list"; return; } ;;
		*)   fail "Unknown action"; return ;;
	esac
	cp -p "$file" "${DIR}/$(basename "$file").before-edit"
	if [ "$2" = add ]; then
		[ -s "$file" ] && [ -n "$(tail -c1 "$file")" ] && echo >> "$file"
		echo "$domain" >> "$file"
	else
		grep -vxF "$domain" "$file" > "${file}.new"; cat "${file}.new" > "$file"; rm -f "${file}.new"
	fi
	if pidof nfqws >/dev/null && [ -x "$ZAPRET_INIT" ]; then
		"$ZAPRET_INIT" restart >/dev/null 2>&1
		sleep 4
		if ! pidof nfqws >/dev/null; then
			cat "${DIR}/$(basename "$file").before-edit" > "$file"
			"$ZAPRET_INIT" restart >/dev/null 2>&1
			fail "Zapret did not start with that change, so the old list was restored"
			return
		fi
	fi
	result true "List updated"
}

zlist_json() { # $1=file
	grep -vE '^[[:space:]]*($|#)' "$1" 2>/dev/null | head -n 300 | while IFS= read -r line; do
		printf '"%s"\n' "$(json_str "$line")"
	done | tr '\n' ',' | sed 's/,$//'
}

# ───────── Notifications (ntfy) ─────────
# Config file: line 1 = topic URL, line 2 = comma list of events, line 3 = language.
notify_conf() { sed -n "${1}p" "$NOTIFYCONF" 2>/dev/null; }
notify_wants() { notify_conf 2 | tr ',' '\n' | grep -qx "$1"; }

# $1=message. Returns 0 only when the server accepted it.
notify_send() {
	url="$(notify_conf 1)"
	[ -n "$url" ] || return 1
	code="$(curl -s -m 15 -o /dev/null -w '%{http_code}' -H "Title: Router" -d "$1" "$url" 2>/dev/null)"
	[ "$code" = "200" ]
}

# $1=en text, $2=tr text
notify_text() { [ "$(notify_conf 3)" = "tr" ] && printf '%s' "$2" || printf '%s' "$1"; }

set_notify() { # $1=https topic URL or "off", $2=events, $3=en|tr
	if [ "$1" = "off" ]; then
		rm -f "$NOTIFYCONF"
		result true "Notifications are off"; return
	fi
	echo "$1" | grep -qE '^https://[A-Za-z0-9.-]+\.[A-Za-z]{2,}(:[0-9]{1,5})?/[A-Za-z0-9_.~-]{1,64}$' || { fail "Enter an address like https://ntfy.sh/your-secret-topic"; return; }
	events=""
	for e in new wan zapret backup firmware; do
		echo ",$2," | grep -q ",$e," && events="${events}${events:+,}$e"
	done
	case "$3" in tr) lang=tr ;; *) lang=en ;; esac
	printf '%s\n%s\n%s\n' "$1" "$events" "$lang" > "$NOTIFYCONF"
	chmod 600 "$NOTIFYCONF"
	result true "Notification settings saved"
}

test_notify() {
	[ -f "$NOTIFYCONF" ] || { fail "Save an address first"; return; }
	if notify_send "$(notify_text "Test notification from your router." "Router'dan test bildirimi.")"; then
		result true "Test notification sent"
	else
		fail "The notification service did not accept the message"
	fi
}

# A device that has never been trusted is announced once.
notify_new_devices() {
	[ -f "$NOTIFYCONF" ] && notify_wants new || return 0
	[ -f "$KNOWN" ] || return 0
	while IFS='|' read -r mac ip network; do
		[ -n "$mac" ] || continue
		grep -qix "$mac" "$KNOWN" 2>/dev/null && continue
		grep -qix "$mac" "$NOTIFIED" 2>/dev/null && continue
		name="$(device_name "$mac")"
		if notify_send "$(notify_text "New device on your network: $name ($ip, $network)" "Ağınıza yeni cihaz bağlandı: $name ($ip, $network)")"; then
			echo "$mac" >> "$NOTIFIED"
		fi
	done < "$CURRENT"
}

# Called once a minute with the ping result. State lives in /tmp, so a reboot
# starts clean and never announces something that happened before it.
notify_check() { # $1=ping ms, empty when the ping failed
	[ -f "$NOTIFYCONF" ] || return 0
	now="$(date +%s)"
	if notify_wants wan; then
		state="$(cat /tmp/.rtdash-n-wan 2>/dev/null)"
		if [ -z "$1" ]; then
			case "$state" in
				"")   echo "miss $now" > /tmp/.rtdash-n-wan ;;
				miss*) echo "down ${state#miss }" > /tmp/.rtdash-n-wan ;;
			esac
		else
			case "$state" in
				down*)
					mins=$(( (now - ${state#down }) / 60 ))
					notify_send "$(notify_text "Internet is back after about $mins min." "İnternet geri geldi (yaklaşık $mins dk kesik kaldı).")" && rm -f /tmp/.rtdash-n-wan ;;
				*) rm -f /tmp/.rtdash-n-wan ;;
			esac
		fi
	fi
	if notify_wants zapret; then
		pidof nfqws >/dev/null && zrun=1 || zrun=0
		zstate="$(cat /tmp/.rtdash-n-zap 2>/dev/null)"
		if [ "$zrun" = 1 ]; then
			[ "$zstate" = down ] && ! notify_send "$(notify_text "Zapret is running again." "Zapret yeniden çalışıyor.")" || echo up > /tmp/.rtdash-n-zap
		else
			case "$zstate" in
				up)    echo miss > /tmp/.rtdash-n-zap ;;
				miss)  notify_send "$(notify_text "Zapret is not running." "Zapret çalışmıyor.")" && echo down > /tmp/.rtdash-n-zap ;;
			esac
		fi
	fi
	if notify_wants firmware && [ "$(nvram get webs_state_flag)" = "1" ]; then
		version="$(firmware_latest)"
		if [ -n "$version" ] && [ "$(cat "${DIR}/notified-firmware" 2>/dev/null)" != "$version" ]; then
			notify_send "$(notify_text "New router firmware is available: $version" "Router için yeni firmware var: $version")" && echo "$version" > "${DIR}/notified-firmware"
		fi
	fi
	if notify_wants backup && [ "$(date +%M)" = "00" ] && [ -d "$BACKUP_DIR" ]; then
		latest="$(ls -1t "$BACKUP_DIR"/zapret-*.tgz 2>/dev/null | head -1)"
		if [ -n "$latest" ] && [ $(( now - $(date -r "$latest" +%s) )) -gt 93600 ] && [ "$(cat /tmp/.rtdash-n-bkp 2>/dev/null)" != "$(date +%j)" ]; then
			notify_send "$(notify_text "No Zapret backup in the last 26 hours." "Son 26 saatte Zapret yedeği alınmadı.")" && date +%j > /tmp/.rtdash-n-bkp
		fi
	fi
}

notify_json() {
	if [ -f "$NOTIFYCONF" ]; then
		printf '{"on":true,"url":"%s","events":"%s"}' "$(json_str "$(notify_conf 1)")" "$(notify_conf 2)"
	else
		printf '{"on":false,"url":"","events":"new,wan,zapret,firmware"}'
	fi
}

full_backup() {
	[ -f "$FULL_BACKUP" ] || { fail "BACKUPMON is not installed"; return; }
	if sh "$FULL_BACKUP" -backup </dev/null >/tmp/rtdash-backupmon.log 2>&1; then
		result true "Full router backup finished"
	else
		fail "The backup failed. See the system log."
	fi
}

settings_json() {
	[ "$(nvram get wan0_dnsenable_x)" = "1" ] && dns_auto=true || dns_auto=false
	[ "$(nvram get upnp_enable)" = "1" ] && upnp=true || upnp=false
	[ "$(nvram get dnspriv_enable)" = "1" ] && dns_dot=true || dns_dot=false
	which stubby >/dev/null 2>&1 && dns_can=true || dns_can=false
	[ -f "$CAKE_OFF" ] && cake_on=false || cake_on=true
	[ -x "$CAKE_CTL" ] || cake_on=false
	rate="$(sed 's/[^0-9].*//' "$CAKE_RATE" 2>/dev/null)"
	[ -x "$CAKE_CTL" ] && c_cake=true || c_cake=false
	blocked=""
	for mac in $(cat "$BLOCKFILE" 2>/dev/null); do
		blocked="${blocked}${blocked:+,}{\"mac\":\"$mac\",\"name\":\"$(json_str "$(device_name "$mac")")\"}"
	done
	radios=""
	for entry in $(radio_list); do
		n="${entry%%|*}"; rest="${entry#*|}"; rest="${rest#*|}"; bid="${rest%%|*}"
		case "$bid" in
			2.4) filter='^[0-9]+$' ;;
			6)   filter='^6g[0-9]+/(80|160)$' ;;
			*)   filter='^[0-9]+/(80|160)$' ;;
		esac
		options="$(wl -i "$(radio_if "$n")" chanspecs 2>/dev/null | awk '{print $1}' | grep -E "$filter" | sed 's/.*/"&"/' | tr '\n' ',' | sed 's/,$//')"
		radios="${radios}${radios:+,}{\"radio\":$n,\"selected\":\"$(nvram get wl${n}_chanspec)\",\"options\":[${options}]}"
	done
	forwards="$(nvram get vts_rulelist | tr '<' '\n' | awk -F'>' 'NF>=5{gsub(/["\\]/, "", $1); printf "%s{\"name\":\"%s\",\"ext\":\"%s\",\"ip\":\"%s\",\"port\":\"%s\",\"proto\":\"%s\"}", (n++ ? "," : ""), $1, $2, $3, $4, $5}')"
	speeds="$(tail -n 12 "$SPEEDFILE" 2>/dev/null | awk -F'|' 'NF==4{printf "%s{\"t\":%s,\"down\":%s,\"up\":%s,\"ping\":%s}", (n++ ? "," : ""), $1, $2, $3, $4}')"
	lan="$(nvram get lan_ipaddr)"
	offline="$(offline_json)"
	printf '{"offline":[%s],"forwards":[%s],"speedtests":[%s],"zapretMode":"%s","subnet":"%s.","dns":{"auto":%s,"first":"%s","second":"%s","dot":%s,"canDot":%s},"upnp":%s,"cake":{"available":%s,"enabled":%s,"rate":%s},"blocked":[%s],"radios":[%s],"zlists":{"user":[%s],"exclude":[%s]},"notify":%s,"outages":%s,"guests":%s}' \
		"$offline" "$forwards" "$speeds" "$(sed -n 's/^MODE_FILTER=//p' /opt/zapret/config 2>/dev/null)" "${lan%.*}" "$dns_auto" "$(nvram get wan0_dns1_x)" "$(nvram get wan0_dns2_x)" "$dns_dot" "$dns_can" "$upnp" "$c_cake" "$cake_on" "${rate:-0}" "$blocked" "$radios" "$(zlist_json "$HOSTS_USER")" "$(zlist_json "$HOSTS_EXCLUDE")" "$(notify_json)" "$(outages_json)" "$(guests_json)"
}

run_command() { # $1=hex encoded request
	echo "$1" | grep -qE '^([0-9a-f]{2})+$' || return 1
	request="$(printf "$(echo "$1" | sed 's/../\\x&/g')" | tr -d '\000-\037')"
	old_ifs="$IFS"; IFS='|'; set -f
	set -- $request
	set +f; IFS="$old_ifs"
	REQ_ID="$(echo "$1" | tr -cd '0-9a-f')"
	verb="$2"
	case "$verb" in
		ztest)  zapret_test ;;
		zsite)  zapret_site "$3" "$4" ;;
		zstrat) set_strategy "$3" ;;
		pause)
			mac="$(to_mac "$3")" || { fail "Invalid device address"; return; }
			set_pause "$mac" "$4" ;;
		guest)   set_guest "$3" "$4" ;;
		guestqr) guest_qr "$3" ;;
		diag)    diagnostics ;;
		updatecheck) check_now ;;
		updateauto)  set_update_check "$3" ;;
		update)  run_update ;;
		name|ip|block)
			mac="$(to_mac "$3")" || { fail "Invalid device address"; return; }
			case "$verb" in
				name)  set_name "$mac" "$4" ;;
				ip)    set_ip "$mac" "$4" ;;
				block) set_block "$mac" "$4" ;;
			esac ;;
		sched)
			mac="$(to_mac "$3")" || { fail "Invalid device address"; return; }
			set_schedule "$mac" "$4" "$5" "$6" ;;
		unsched)
			mac="$(to_mac "$3")" || { fail "Invalid device address"; return; }
			clear_schedule "$mac" ;;
		zmode)  set_zapret_mode "$3" ;;
		zlist)  zapret_list "$3" "$4" "$5" ;;
		wifiqr) wifi_qr "$3" ;;
		notify) set_notify "$3" "$4" "$5" ;;
		notifytest) test_notify ;;
		fwadd)  forward_add "$3" "$4" "$5" "$6" "$7" ;;
		fwdel)  forward_delete "$3" ;;
		wake)
			mac="$(to_mac "$3")" || { fail "Invalid device address"; return; }
			wake_device "$mac" ;;
		forget)
			mac="$(to_mac "$3")" || { fail "Invalid device address"; return; }
			forget_device "$mac" ;;
		trust)
			mac="$(to_mac "$3")" || { fail "Invalid device address"; return; }
			trust_device "$mac" ;;
		speed)  log_speed "$3" "$4" "$5" ;;
		wifi)   set_wifi "$3" "$4" ;;
		dns)    set_dns "$3" "$4" "$5" ;;
		upnp)   set_upnp "$3" ;;
		cake)   set_cake "$3" ;;
		log)    show_log ;;
		backup) full_backup ;;
		reboot) result true "The router is restarting"; sleep 3; service reboot ;;
		*)      fail "Unknown action" ;;
	esac
}
