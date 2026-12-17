#!/bin/sh
# Router dashboard page for Asuswrt-Merlin.
# Usage: rt-dashboard.sh {install|uninstall|mount|refresh|blocks|event <type> <target>}
ADDON="rt-dashboard"
DIR="/jffs/addons/${ADDON}"
SELF="${DIR}/rt-dashboard.sh"
SRC="${DIR}/dashboard.asp"
MAP3D_SRC="${DIR}/rtdash-map3d.js"
DATA="/www/user/rtdash-data.htm"
MAP3D="/www/user/rtdash-map3d.js"
MENUTREE="/www/require/modules/menuTree.js"
MENUTREE_TMP="/tmp/menuTree.js"
MENU_ANCHORS="Advanced_Wireless_Survey.asp Tools_Sysinfo.asp Main_LogStatus_Content.asp Advanced_WAN_Content.asp"
SEE="/jffs/scripts/service-event-end"
SS="/jffs/scripts/services-start"
FS="/jffs/scripts/firewall-start"
TAG="# ${ADDON}"
LOCK="/tmp/.rt-dashboard.lock"
ZAPRET_CONF="/opt/zapret/config"
BACKUP_SCRIPT="/jffs/scripts/zapret-backup.sh"

[ -f /usr/sbin/helper.sh ] && . /usr/sbin/helper.sh
. "${DIR}/rt-settings.sh"
. "${DIR}/rt-extras.sh"
. "${DIR}/rt-zapret.sh"
BACKUP_DIR="${USB:-/tmp}/router-backups/zapret"

# "<" is escaped because httpd may expand template tags inside .htm files.
json_str() {
	printf '%s' "$1" | tr -d '\000-\037' | sed -e 's/\\/\\\\/g' -e 's/"/\\"/g' -e 's/</\\u003c/g'
}

device_name() { # $1=MAC in upper case
	n="$(nvram get custom_clientlist | tr '<' '\n' | awk -F'>' -v m="$1" 'toupper($2)==m{print $1; exit}')"
	[ -n "$n" ] || n="$(awk -v m="$1" 'toupper($2)==m && $4!="*"{print $4; exit}' /var/lib/misc/dnsmasq.leases)"
	[ -n "$n" ] || n="$1"
	printf '%s' "$n"
}

device_ip() { # $1=MAC in upper case
	ip="$(awk -v m="$1" 'toupper($4)==m && $6=="br0"{print $1; exit}' /proc/net/arp)"
	[ -n "$ip" ] || ip="$(awk -v m="$1" 'toupper($2)==m{print $3; exit}' /var/lib/misc/dnsmasq.leases)"
	printf '%s' "$ip"
}

device_json() { # $1=MAC $2=network $3=rssi or null $4=band id or wired
	is_blocked "$1" && blocked=true || blocked=false
	grep -qix "$1" "$KNOWN" 2>/dev/null && fresh=false || fresh=true
	echo "$1|$(device_ip "$1")|$2" >> "$CURRENT"
	printf '{"new":%s,"band":"%s","mac":"%s","name":"%s","ip":"%s","network":"%s","rssi":%s,"reserved":"%s","blocked":%s,"schedule":%s,"paused":%s}' \
		"$fresh" "$4" "$1" "$(json_str "$(device_name "$1")")" "$(device_ip "$1")" "$(json_str "$2")" "$3" "$(reserved_ip "$1")" "$blocked" "$(schedule_json "$1")" "$(paused_until "$1")"
}

wan_prefix() { [ "$(nvram get wan1_primary)" = "1" ] && echo wan1 || echo wan0; }

# Kernels before 3.14 have no MemAvailable line.
mem_percent() {
	awk '/^MemTotal:/{t=$2} /^MemAvailable:/{a=$2; seen=1} /^(MemFree|Buffers|Cached):/{f+=$2}
		END{print int(100*(t-(seen ? a : f))/t)}' /proc/meminfo
}

cpu_sample() { awk '/^cpu /{t=0; for(i=2;i<=NF;i++) t+=$i; print t, $5+$6}' /proc/stat; }

cpu_percent() {
	set -- $(cpu_sample); t1=$1; i1=$2
	sleep 1
	set -- $(cpu_sample)
	echo $(( ($1 - t1) > 0 ? 100 * (($1 - t1) - ($2 - i1)) / ($1 - t1) : 0 ))
}

# An address table entry outlives the device by hours. Count it only when the
# switch saw the device lately or it answers now.
wired_present() { # $1=MAC $2=IP $3=MACs in the switch table
	case "$3" in *" $1 "*) return 0 ;; esac
	which arping >/dev/null 2>&1 || return 0
	arping -f -q -I br0 -c 2 -w 2 "$2" 2>/dev/null
}

refresh() {
	# A lock older than a minute belongs to a run that died.
	if ! mkdir "$LOCK" 2>/dev/null; then
		[ $(( $(date +%s) - $(date -r "$LOCK" +%s 2>/dev/null || echo 0) )) -gt 60 ] || return 0
		rmdir "$LOCK" 2>/dev/null
		mkdir "$LOCK" 2>/dev/null || return 0
	fi

	# The first run trusts everything already connected, so only later arrivals are "new".
	if [ ! -f "$KNOWN" ]; then
		{
			for ifc in $(main_ifaces); do wl -i "$ifc" assoclist 2>/dev/null | awk '{print toupper($2)}'; done
			awk '$3=="0x2" && $6=="br0"{print toupper($4)}' /proc/net/arp
		} | sort -u > "$KNOWN"
	fi

	: > "$CURRENT"
	wifi=""; devices=""; seen=" "
	for entry in $(radio_list); do
		unit="${entry%%|*}"; rest="${entry#*|}"; ifc="${rest%%|*}"; bid="${rest#*|}"
		band="$(band_label "$bid")"
		prefix="${rest##*|}"; bid="${bid%%|*}"; band="$(band_label "$bid")"
		ssid="$(nvram get "${prefix}_ssid")"
		spec="$(wl -i "$(radio_if "$unit")" chanspec 2>/dev/null | awk '{print $1}')"
		macs="$(wl -i "$ifc" assoclist 2>/dev/null | awk '{print toupper($2)}')"
		count=0
		for mac in $macs; do
			count=$((count + 1)); seen="${seen}${mac} "
			rssi="$(wl -i "$ifc" sta_info "$mac" 2>/dev/null | awk '/smoothed rssi:/{print $3; exit}')"
			devices="${devices}${devices:+,}$(device_json "$mac" "$ssid" "${rssi:-null}" "$bid")"
		done
		wifi="${wifi}${wifi:+,}{\"id\":\"${bid}\",\"unit\":${unit},\"band\":\"${band}\",\"ssid\":\"$(json_str "$ssid")\",\"chanspec\":\"${spec}\",\"clients\":${count}}"
	done
	fdb="$(brctl showmacs br0 2>/dev/null | awk 'NR>1{printf " %s ", toupper($2)}')"
	for pair in $(awk '$3=="0x2" && $6=="br0"{print toupper($4) "=" $1}' /proc/net/arp); do
		mac="${pair%=*}"
		case "$seen" in *" $mac "*) continue ;; esac
		wired_present "$mac" "${pair#*=}" "$fdb" || continue
		seen="${seen}${mac} "
		devices="${devices}${devices:+,}$(device_json "$mac" "Wired / other" null wired)"
	done

	mem="$(mem_percent)"; wan="$(wan_prefix)"
	ping_ms="$(ping -c 3 -W 2 8.8.8.8 2>/dev/null | awk -F'[=/]' '/min\/avg\/max/{printf "%d", $5 + 0.5}')"
	[ "$(nvram get "${wan}_state_t")" = "2" ] && online=true || online=false

	pidof nfqws >/dev/null && running=true || running=false
	mode="$(sed -n 's/^MODE_FILTER=//p' "$ZAPRET_CONF" 2>/dev/null)"
	[ "$mode" = "none" ] && mode="all"
	strategy="$(sed -n 's/^ZG_STRAT=//p' "$ZAPRET_CONF" 2>/dev/null | tail -1)"
	version="$(/opt/zapret/nfq/nfqws --version 2>&1 | awk 'NR==1{print $3}')"

	latest="$(ls -1t "$BACKUP_DIR"/zapret-*.tgz 2>/dev/null | head -1)"
	backup_time=null
	[ -n "$latest" ] && backup_time="$(date -r "$latest" +%s)"
	backup_count="$(ls -1 "$BACKUP_DIR"/zapret-*.tgz 2>/dev/null | wc -l | tr -d ' ')"

	# The daily time of the backup job, empty when none is scheduled.
	backup_at="$(cru l 2>/dev/null | grep -F "$BACKUP_SCRIPT" | awk '$1 ~ /^[0-9]+$/ && $2 ~ /^[0-9]+$/ {printf "%02d:%02d", $2, $1; exit}')"

	update_device_db
	cat > "${DATA}.tmp" <<EOF
{"generated":$(date +%s),"model":"$(json_str "$(nvram get productid)")","online":${online},"wan":"$(json_str "$(nvram get "${wan}_proto")")","uptime":$(awk '{print int($1)}' /proc/uptime),
"cpu":$(cpu_percent),"memory":${mem},"ping":${ping_ms:-null},
"wifi":[${wifi}],
"devices":[${devices}],
"zapret":{"running":${running},"mode":"$(json_str "$mode")","strategy":"$(json_str "$strategy")","version":"$(json_str "$version")","health":$(zapret_health_json)},
"backup":{"latest":${backup_time},"count":${backup_count},"at":"${backup_at}"},
"caps":$(caps_json),
"system":$(system_json),
"app":$(app_json),
"settings":$(settings_json)}
EOF
	mv -f "${DATA}.tmp" "$DATA"
	( notify_new_devices ) >/dev/null 2>&1 &
	rmdir "$LOCK"
}

# History: one line per minute, summarised into the file the History tab reads.
HISTORY_JSON="/www/user/rtdash-history.htm"
history_file() {
	if [ -n "$USB" ]; then mkdir -p "$DATA_DIR"; echo "$DATA_DIR/history.csv"
	else echo /tmp/rtdash-history.csv; fi
}

history_series() { # $1=file $2=now $3=seconds per bin $4=bins
	awk -F, -v now="$2" -v step="$3" -v n="$4" '
		function arr(a, cnt,   j, s) {
			s = ""
			for (j = 0; j < n; j++) s = s (j ? "," : "") (cnt[j] > 0 ? sprintf("%.2f", a[j] / cnt[j]) : "null")
			return "[" s "]"
		}
		BEGIN { start = now - step * n }
		$1 >= start {
			i = int(($1 - start) / step); if (i >= n) i = n - 1
			if (pt > 0 && $1 > pt && $2 >= prx && $3 >= ptx) {
				dt = $1 - pt; d[i] += ($2 - prx) * 8 / dt / 1000000; u[i] += ($3 - ptx) * 8 / dt / 1000000; rc[i]++
			}
			c[i] += $4; m[i] += $5; k[i]++
			if ($6 != "") { p[i] += $6; pc[i]++ }
		}
		{ pt = $1; prx = $2; ptx = $3 }
		END { printf "{\"step\":%d,\"down\":%s,\"up\":%s,\"cpu\":%s,\"mem\":%s,\"ping\":%s}", step, arr(d, rc), arr(u, rc), arr(c, k), arr(m, k), arr(p, pc) }
	' "$1"
}

# Data per Wi-Fi device and day, from the radio's byte counters. Wired devices have
# no counters because the flow cache bypasses the kernel.
USAGE_JSON="/www/user/rtdash-usage.htm"
usage_update() {
	mkdir -p "$DATA_DIR"
	for ifc in $(main_ifaces); do
		for mac in $(wl -i "$ifc" assoclist 2>/dev/null | awk '{print toupper($2)}'); do
			wl -i "$ifc" sta_info "$mac" 2>/dev/null | awk -v m="$mac" '/tx total bytes:/{x=$4} /rx data bytes:/{r=$4} END{print m, x+0, r+0}'
		done
	done > /tmp/.rtdash-ucur
	if [ -f /tmp/.rtdash-uprev ]; then
		day="$(date +%Y%m%d)"; cutoff="$(date -d "@$(( $(date +%s) - 35 * 86400 ))" +%Y%m%d)"
		touch "$DATA_DIR/usage.csv"
		awk 'FNR == NR { px[$1] = $2; pr[$1] = $3; next }
			{ dx = ($1 in px && $2 >= px[$1]) ? $2 - px[$1] : $2; dr = ($1 in pr && $3 >= pr[$1]) ? $3 - pr[$1] : $3; print $1, dx, dr }' \
			/tmp/.rtdash-uprev /tmp/.rtdash-ucur > /tmp/.rtdash-udelta
		awk -F'|' -v day="$day" -v cutoff="$cutoff" '
			FNR == NR { split($0, f, " "); dd[f[1]] = f[2]; du[f[1]] = f[3]; next }
			$1 < cutoff { next }
			$1 == day && ($2 in dd) { $3 += dd[$2]; $4 += du[$2]; done[$2] = 1 }
			{ printf "%s|%s|%.0f|%.0f\n", $1, $2, $3, $4 }
			END { for (m in dd) if (!(m in done)) printf "%s|%s|%.0f|%.0f\n", day, m, dd[m], du[m] }
		' /tmp/.rtdash-udelta "$DATA_DIR/usage.csv" > "$DATA_DIR/usage.tmp" && mv -f "$DATA_DIR/usage.tmp" "$DATA_DIR/usage.csv"
	fi
	mv -f /tmp/.rtdash-ucur /tmp/.rtdash-uprev
}

usage_json() {
	today="$(date +%Y%m%d)"; week="$(date -d "@$(( $(date +%s) - 6 * 86400 ))" +%Y%m%d)"; month="$(date -d "@$(( $(date +%s) - 29 * 86400 ))" +%Y%m%d)"
	awk -F'|' -v today="$today" -v week="$week" -v month="$month" '
		$1 >= month { md[$2] += $3; mu[$2] += $4; seen[$2] = 1 }
		$1 >= week { wd[$2] += $3; wu[$2] += $4 }
		$1 == today { td[$2] += $3; tu[$2] += $4 }
		END {
			printf "{\"rows\":["
			for (m in seen) printf "%s{\"mac\":\"%s\",\"day\":[%.0f,%.0f],\"week\":[%.0f,%.0f],\"month\":[%.0f,%.0f]}", (n++ ? "," : ""), m, td[m], tu[m], wd[m], wu[m], md[m], mu[m]
			printf "]}\n"
		}' "$DATA_DIR/usage.csv" 2>/dev/null
}

sample() { # $1=force writes the summary now
	force="$1"
	hist="$(history_file)"
	wan="$(wan_prefix)"; dev="$(nvram get "${wan}_pppoe_ifname")"; [ -n "$dev" ] || dev="$(nvram get "${wan}_ifname")"
	bytes="$(sed 's/:/ /' /proc/net/dev | awk -v d="$dev" '$1==d{print $2, $10}')"
	set -- $(cpu_sample); total=$1; idle=$2
	set -- $(cat /tmp/.rtdash-cpuprev 2>/dev/null); ptotal=${1:-0}; pidle=${2:-0}
	echo "$total $idle" > /tmp/.rtdash-cpuprev
	cpu=0; [ $((total - ptotal)) -gt 0 ] && [ "$ptotal" -gt 0 ] && cpu=$(( 100 * ((total - ptotal) - (idle - pidle)) / (total - ptotal) ))
	mem="$(mem_percent)"
	ms="$(ping -c 1 -W 1 8.8.8.8 2>/dev/null | awk -F'[=/]' '/min\/avg\/max/{printf "%d", $5 + 0.5}')"
	[ -n "$bytes" ] && echo "$(date +%s),$(echo "$bytes" | tr ' ' ','),${cpu},${mem},${ms}" >> "$hist"
	# Seven days of minutes.
	[ "$(wc -l < "$hist")" -gt 10500 ] && { tail -n 10080 "$hist" > "${hist}.tmp" && mv -f "${hist}.tmp" "$hist"; }
	usage_update
	( notify_check "$ms" ) >/dev/null 2>&1 &
	outage_check "$ms"
	cake_keep
	( update_check ) >/dev/null 2>&1 &
	( zapret_guard ) >/dev/null 2>&1 &
	minute="$(date +%M | sed 's/^0//; s/^$/0/')"
	if [ "$force" = force ] || [ $((minute % 5)) -eq 0 ]; then
		now="$(date +%s)"
		printf '{"t":%s,"day":%s,"week":%s}\n' "$now" "$(history_series "$hist" "$now" 300 288)" "$(history_series "$hist" "$now" 1800 336)" > "${HISTORY_JSON}.tmp" \
			&& mv -f "${HISTORY_JSON}.tmp" "$HISTORY_JSON"
		usage_json > "${USAGE_JSON}.tmp" && mv -f "${USAGE_JSON}.tmp" "$USAGE_JSON"
		refresh
	fi
}

# Per-client speed for Wi-Fi devices. The page sends a heartbeat every 15 s while
# it is open; the loop stops by itself when the heartbeat goes stale.
RATES="/www/user/rtdash-rates.htm"
HEARTBEAT="/tmp/.rtdash-heartbeat"
RATES_PID="/tmp/.rtdash-rates.pid"
rates_loop() {
	touch "$HEARTBEAT"
	[ -f "$RATES_PID" ] && kill -0 "$(cat "$RATES_PID")" 2>/dev/null && return
	echo $$ > "$RATES_PID"
	: > /tmp/.rtdash-prev
	while [ $(( $(date +%s) - $(date -r "$HEARTBEAT" +%s 2>/dev/null || echo 0) )) -lt 25 ]; do
		now="$(awk '{print $1}' /proc/uptime)"
		for ifc in $(main_ifaces); do
			for mac in $(wl -i "$ifc" assoclist 2>/dev/null | awk '{print toupper($2)}'); do
				wl -i "$ifc" sta_info "$mac" 2>/dev/null | awk -v m="$mac" -v t="$now" '/tx total bytes:/{x=$4} /rx data bytes:/{r=$4} END{print m, x+0, r+0, t}'
			done
		done > /tmp/.rtdash-cur
		rates="$(awk 'FNR==NR{ptx[$1]=$2; prx[$1]=$3; pt[$1]=$4; next}
			($1 in pt) && ($4 - pt[$1]) > 0 && $2 >= ptx[$1] && $3 >= prx[$1] {
				dt = $4 - pt[$1]
				printf "%s\"%s\":[%d,%d]", (n++ ? "," : ""), $1, ($2 - ptx[$1]) * 8 / dt / 1000, ($3 - prx[$1]) * 8 / dt / 1000 }' /tmp/.rtdash-prev /tmp/.rtdash-cur)"
		mv -f /tmp/.rtdash-cur /tmp/.rtdash-prev
		printf '{"t":%s,"kbps":{%s}}\n' "$(date +%s)" "$rates" > "${RATES}.tmp" && mv -f "${RATES}.tmp" "$RATES"
		sleep 2
	done
	rm -f "$RATES_PID"
}

mount_ui() {
	page="$(am_settings_get rtdash_page)"
	if [ -z "$page" ]; then
		am_get_webui_page "$SRC"
		[ "$am_webui_page" = "none" ] && { logger -t "$ADDON" "no free user page slot"; return 1; }
		page="$am_webui_page"
		am_settings_set rtdash_page "$page"
	fi
	cp -f "$SRC" "/www/user/${page}"
	[ -f "$MAP3D_SRC" ] && cp -f "$MAP3D_SRC" "$MAP3D"
	apply_blocks
	sync_cron
	cru a rtdashsample "* * * * * $SELF sample"
	[ -f "$MENUTREE_TMP" ] || cp -f "$MENUTREE" "$MENUTREE_TMP"
	sed -i '\~tabName: "Dashboard"~d' "$MENUTREE_TMP"
	for anchor in $MENU_ANCHORS; do
		grep -q "url: \"${anchor}\", tabName:" "$MENUTREE_TMP" && break
	done
	sed -i "/url: \"${anchor}\", tabName:/a {url: \"${page}\", tabName: \"Dashboard\"}," "$MENUTREE_TMP"
	# sed -i replaces the file, so the bind mount has to be redone.
	umount "$MENUTREE" 2>/dev/null
	mount -o bind "$MENUTREE_TMP" "$MENUTREE"
	refresh
	logger -t "$ADDON" "mounted as ${page}"
}

# The script Merlin runs must exist, start with a shebang and be executable.
user_script() {
	[ -f "$1" ] || echo '#!/bin/sh' > "$1"
	chmod 755 "$1"
}

install() {
	mkdir -p /jffs/scripts
	user_script "$SEE"; user_script "$SS"; user_script "$FS"
	grep -q "$TAG\$" "$SEE" || echo "[ -x $SELF ] && $SELF event \"\$@\" & $TAG" >> "$SEE"
	grep -q "$TAG\$" "$SS" || echo "[ -x $SELF ] && { sleep 30; $SELF mount; } & $TAG" >> "$SS"
	grep -q "$TAG\$" "$FS" || echo "[ -x $SELF ] && $SELF blocks & $TAG" >> "$FS"
	mount_ui && echo "installed: /user/$(am_settings_get rtdash_page)"
}

uninstall() {
	sed -i "/$TAG\$/d" "$SEE" "$SS" "$FS"
	iptables -D FORWARD -j "$CHAIN" 2>/dev/null
	iptables -F "$CHAIN" 2>/dev/null
	iptables -X "$CHAIN" 2>/dev/null
	cru d rtdash 2>/dev/null
	cru d rtdashsample 2>/dev/null
	rm -f "$HISTORY_JSON" "$USAGE_JSON"
	[ -f "$RATES_PID" ] && kill "$(cat "$RATES_PID")" 2>/dev/null
	rm -f "$RATES" "$RATES_PID" "$HEARTBEAT" "$BLOCK_SIG"
	page="$(am_settings_get rtdash_page)"
	[ -n "$page" ] && rm -f "/www/user/${page}"
	rm -f "$DATA" "$RESULT" "$LOGVIEW" "$MAP3D" "$DIAGFILE"
	sed -i '\~tabName: "Dashboard"~d' "$MENUTREE_TMP" 2>/dev/null
	umount "$MENUTREE" 2>/dev/null
	mount -o bind "$MENUTREE_TMP" "$MENUTREE"
	am_settings_set rtdash_page ""
	echo "uninstalled"
}

event() { # $1=type $2=target
	case "$2" in
		rtdashrefresh) refresh ;;
		rtdashbackup) [ -x "$BACKUP_SCRIPT" ] && "$BACKUP_SCRIPT"; refresh ;;
		zapretrestart|zapreton|zapretoff) sleep 8; refresh ;;
		httpd) sleep 8; mount_ui ;;
		rtdashrates) rates_loop >/dev/null 2>&1 ;;
		rtdc*) run_command "${2#rtdc}"; refresh ;;
	esac
}

case "$1" in
	install)   install ;;
	uninstall) uninstall ;;
	mount)     mount_ui ;;
	refresh)   refresh ;;
	blocks)    apply_blocks; sync_cron ;;
	sample)    sample "$2" ;;
	event)     event "$2" "$3" ;;
	*)         echo "usage: $0 {install|uninstall|mount|refresh|blocks}"; exit 1 ;;
esac
