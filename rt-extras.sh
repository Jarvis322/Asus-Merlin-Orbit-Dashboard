#!/bin/sh
# Timed pause, outage log, guest networks, diagnostics and self-update.
# Sourced by rt-dashboard.sh after rt-settings.sh.

RAW="${RTDASH_RAW:-https://raw.githubusercontent.com/Jarvis322/Asus-Merlin-Orbit-Dashboard/main}"
VERSIONFILE="${DIR}/VERSION"
LATESTFILE="/tmp/.rtdash-latest"
CHECKSTAMP="/tmp/.rtdash-checked"
NOUPDATECHECK="${DIR}/no-update-check"
PAUSEFILE="${DIR}/paused"
OUTAGEFILE="${DIR}/outages"
OUTSTATE="/tmp/.rtdash-outage"
DIAGFILE="/www/user/rtdash-diag.htm"

# ───────── Timed pause ─────────
# One "MAC|unix time the pause ends" line per device.
paused_now() {
	awk -F'|' -v now="$(date +%s)" '$2 > now {print $1}' "$PAUSEFILE" 2>/dev/null
}

prune_paused() {
	[ -s "$PAUSEFILE" ] || return 0
	awk -F'|' -v now="$(date +%s)" '$2 > now' "$PAUSEFILE" > "${PAUSEFILE}.tmp"
	mv -f "${PAUSEFILE}.tmp" "$PAUSEFILE"
}

paused_until() { # $1=MAC, prints the end time or null
	until="$(awk -F'|' -v m="$1" -v now="$(date +%s)" '$1 == m && $2 > now {print $2; exit}' "$PAUSEFILE" 2>/dev/null)"
	echo "${until:-null}"
}

set_pause() { # $1=MAC $2=minutes, 0 resumes
	case "$2" in 0|30|60|180|720) ;; *) fail "Unknown pause length"; return ;; esac
	touch "$PAUSEFILE"
	sed -i "/^$1|/d" "$PAUSEFILE"
	[ "$2" -gt 0 ] && echo "$1|$(( $(date +%s) + $2 * 60 ))" >> "$PAUSEFILE"
	apply_blocks
	sync_cron
	if [ "$2" -gt 0 ]; then result true "Internet paused for this device"
	else result true "Internet restored for this device"; fi
}

# ───────── Outage log ─────────
# Called once a minute. Two failed minutes in a row count as an outage.
outage_check() { # $1=ping ms, empty when the ping failed
	now="$(date +%s)"
	ok="$1"
	# A second address, so one unreachable server is not reported as an outage.
	[ -n "$ok" ] || { ping -c 1 -W 2 1.1.1.1 >/dev/null 2>&1 && ok=1; }
	read -r start count 2>/dev/null < "$OUTSTATE" || { start=""; count=0; }
	if [ -z "$ok" ]; then
		[ -n "$start" ] || start="$now"
		echo "$start $(( ${count:-0} + 1 ))" > "$OUTSTATE"
		return
	fi
	if [ -n "$start" ]; then
		# Times from before the clock was set are not real outages.
		if [ "${count:-0}" -ge 2 ] && [ "$start" -gt 1600000000 ] && [ $((now - start)) -lt 604800 ]; then
			echo "${start}|${now}" >> "$OUTAGEFILE"
			tail -n 100 "$OUTAGEFILE" > "${OUTAGEFILE}.tmp" && mv -f "${OUTAGEFILE}.tmp" "$OUTAGEFILE"
		fi
		rm -f "$OUTSTATE"
	fi
}

outages_json() {
	list="$(tail -n 30 "$OUTAGEFILE" 2>/dev/null | awk -F'|' 'NF == 2 {printf "%s{\"s\":%d,\"e\":%d}", (n++ ? "," : ""), $1, $2}')"
	read -r start count 2>/dev/null < "$OUTSTATE" || { start=""; count=0; }
	[ -n "$start" ] && [ "${count:-0}" -ge 2 ] && list="${list}${list:+,}{\"s\":${start},\"e\":null}"
	printf '[%s]' "$list"
}

# ───────── Guest networks ─────────
# Only networks the owner created are listed; the router's own profiles are not.
has_sdn() { nvram get rc_support | grep -qw mtlancfg; }

# One "id|enabled|ssid|nvram key" line per guest network.
guest_list() {
	if has_sdn; then
		# sdn_rl entries: index>profile>enabled>vlan>subnet>wifi profile>...
		printf '%s' "$(nvram get sdn_rl)" | tr '<' '\n' | awk -F'>' 'NF > 5 && $2 !~ /^(DEFAULT|MAINBH|MAINFH.*|MLO|LEGACY)$/ && $6 > 0 {print $1, $3, $6}' |
		while read -r idx on apg; do
			ssid="$(nvram get "apg${apg}_ssid")"
			[ -n "$ssid" ] && echo "sdn${idx}|${on}|${ssid}|apg${apg}"
		done
	else
		mains=" $(radio_list | awk -F'|' '{printf "%s ", $4}')"
		for entry in $(radio_list); do
			unit="${entry%%|*}"
			for n in 1 2 3; do
				p="wl${unit}.${n}"
				case "$mains" in *" $p "*) continue ;; esac
				ssid="$(nvram get "${p}_ssid")"
				on="$(nvram get "${p}_bss_enabled")"
				# Unused slots carry the factory name.
				[ "$on" = "1" ] || case "$ssid" in ""|ASUS*) continue ;; esac
				echo "${p}|${on:-0}|${ssid}|${p}"
			done
		done
	fi
}

guests_json() {
	out="$(guest_list | while IFS='|' read -r id on ssid key; do
		[ "$on" = "1" ] && on=true || on=false
		printf '{"id":"%s","on":%s,"ssid":"%s"},' "$id" "$on" "$(json_str "$ssid")"
	done)"
	has_sdn && page="SDN.asp" || page="Guest_network.asp"
	printf '{"page":"%s","list":[%s]}' "$page" "${out%,}"
}

set_guest() { # $1=id $2=0|1
	case "$2" in 0|1) ;; *) fail "Unknown value"; return ;; esac
	key="$(guest_list | awk -F'|' -v id="$1" '$1 == id {print $4; exit}')"
	[ -n "$key" ] || { fail "Unknown guest network"; return; }
	case "$1" in
		sdn*)
			idx="${1#sdn}"
			new="$(printf '%s' "$(nvram get sdn_rl)" | awk -v i="$idx" -v v="$2" 'BEGIN{RS="<"; FS=">"; OFS=">"} NR > 1 {if ($1 == i) $3 = v; printf "<%s", $0}')"
			[ -n "$new" ] || { fail "The guest network could not be changed"; return; }
			nvram set "sdn_rl=$new"
			nvram set "${key}_enable=$2"
			nvram commit
			service "restart_wireless;restart_sdn ${idx}" >/dev/null 2>&1 ;;
		*)
			nvram set "${key}_bss_enabled=$2"
			nvram commit
			service restart_wireless >/dev/null 2>&1 ;;
	esac
	sleep 20
	if [ "$2" = "1" ]; then result true "Guest network is on"
	else result true "Guest network is off"; fi
}

guest_qr() { # $1=id
	key="$(guest_list | awk -F'|' -v id="$1" '$1 == id {print $4; exit}')"
	[ -n "$key" ] || { fail "Unknown guest network"; return; }
	case "$1" in
		sdn*)
			# apg security entries: radios>auth>cipher>password>index
			sec="$(nvram get "${key}_security" | tr '<' '\n' | awk -F'>' 'NF >= 4 {print; exit}')"
			auth="$(echo "$sec" | cut -d'>' -f2)"
			psk="$(echo "$sec" | cut -d'>' -f4)"
			hidden="$(nvram get "${key}_hide_ssid")" ;;
		*)
			auth="$(nvram get "${key}_auth_mode_x")"
			psk="$(nvram get "${key}_wpa_psk")"
			hidden="$(nvram get "${key}_closed")" ;;
	esac
	write_wifi_qr "$(nvram get "${key}_ssid")" "$auth" "$psk" "$hidden"
}

# ───────── Updates ─────────
app_version() { cat "$VERSIONFILE" 2>/dev/null || echo 0; }

# True when $1 is a higher dotted version than $2.
version_newer() {
	awk -v a="$1" -v b="$2" 'BEGIN{split(a, x, "."); split(b, y, "."); for (i = 1; i <= 3; i++) { if (x[i]+0 > y[i]+0) exit 0; if (x[i]+0 < y[i]+0) exit 1 } exit 1}'
}

# $1=force. Once a day, unless the owner turned it off.
update_check() {
	[ "$1" = force ] || [ ! -f "$NOUPDATECHECK" ] || return 0
	if [ "$1" != force ] && [ -f "$CHECKSTAMP" ]; then
		[ $(( $(date +%s) - $(date -r "$CHECKSTAMP" +%s) )) -lt 86400 ] && return 0
	fi
	touch "$CHECKSTAMP"
	latest="$(curl -fsSL -m 15 "$RAW/VERSION" 2>/dev/null | head -1)"
	echo "$latest" | grep -qE '^[0-9]+(\.[0-9]+){1,2}$' || return 1
	echo "$latest" > "$LATESTFILE"
}

app_json() {
	current="$(app_version)"; latest="$(cat "$LATESTFILE" 2>/dev/null)"
	version_newer "$latest" "$current" && update=true || update=false
	[ -f "$NOUPDATECHECK" ] && auto=false || auto=true
	printf '{"version":"%s","latest":"%s","update":%s,"auto":%s}' "$current" "${latest:-$current}" "$update" "$auto"
}

set_update_check() { # $1=0|1
	case "$1" in
		0) touch "$NOUPDATECHECK"; result true "Update checks are off" ;;
		1) rm -f "$NOUPDATECHECK"; result true "Update checks are on" ;;
		*) fail "Unknown value" ;;
	esac
}

check_now() {
	update_check force || { fail "GitHub could not be reached"; return; }
	if version_newer "$(cat "$LATESTFILE")" "$(app_version)"; then result true "A new version is available"
	else result true "You have the latest version"; fi
}

run_update() {
	script=/tmp/rtdash-update.sh
	curl -fsSL -m 60 "$RAW/install.sh" -o "$script" && sh -n "$script" || { fail "The installer could not be downloaded"; return; }
	if REPO="$RAW" sh "$script" </dev/null >/tmp/rtdash-update.log 2>&1; then
		rm -f "$script" "$CHECKSTAMP"
		result true "Updated. Reload the page."
		# The files on disk are new, so the next refresh must run them, not this process.
		"$SELF" refresh
		exit 0
	fi
	fail "The update failed. See /tmp/rtdash-update.log on the router."
}

# ───────── Diagnostics ─────────
# For bug reports. No network names, addresses, device names or passwords.
have() { which "$1" >/dev/null 2>&1 && echo yes || echo no; }

diagnostics() {
	{
		echo "dashboard: $(app_version)"
		echo "model: $(nvram get productid)"
		echo "firmware: $(nvram get firmver | tr -d .).$(nvram get buildno)_$(nvram get extendno)"
		echo "kernel: $(uname -r) $(uname -m)"
		echo "add-on pages: $(nvram get rc_support | grep -qw am_addons && echo yes || echo no), sdn: $(has_sdn && echo yes || echo no)"
		echo "page: $(am_settings_get rtdash_page), menu entry: $(grep -c 'tabName: "Dashboard"' "$MENUTREE_TMP" 2>/dev/null)"
		echo "wan: $(nvram get "$(wan_prefix)_proto"), dual wan unit: $(wan_prefix)"
		echo "jffs free KB: $(df -k /jffs | awk 'NR==2{print $4}'), usb: $([ -n "$USB" ] && echo yes || echo no)"
		echo "MemAvailable: $(grep -q '^MemAvailable:' /proc/meminfo && echo yes || echo no)"
		echo "tools: curl=$(have curl) wl=$(have wl) ether-wake=$(have ether-wake) wg=$(have wg) fc=$(have fc) hexdump=$(have hexdump) cru=$(have cru) arping=$(have arping) brctl=$(have brctl)"
		echo "wl_ifnames: $(nvram get wl_ifnames)"
		for entry in $(radio_list); do
			unit="${entry%%|*}"; rest="${entry#*|}"; ifc="${rest%%|*}"; rest="${rest#*|}"; bid="${rest%%|*}"; prefix="${rest#*|}"
			rif="$(radio_if "$unit")"
			sta="$(wl -i "$ifc" assoclist 2>/dev/null | awk '{print $2; exit}')"
			info="$([ -n "$sta" ] && wl -i "$ifc" sta_info "$sta" 2>/dev/null)"
			echo "radio ${unit}: band=${bid} nband=$(nvram get "wl${unit}_nband") if=${rif} main=${prefix} main-if=${ifc} clients=$(wl -i "$ifc" assoclist 2>/dev/null | wc -l | tr -d ' ')" \
				"chanspec=$(wl -i "$rif" chanspec 2>/dev/null | awk '{print $1}') temp=$(wl -i "$rif" phy_tempsense 2>/dev/null | awk '{print $1; exit}')" \
				"rssi=$(echo "$info" | grep -q 'smoothed rssi:' && echo yes || echo no) bytes=$(echo "$info" | grep -q 'tx total bytes:' && echo yes || echo no)"
		done
		echo "cpu temp source: thermal=$(cat /sys/class/thermal/thermal_zone0/temp 2>/dev/null) dmu=$([ -r /proc/dmu/temperature ] && echo yes || echo no)"
		echo "features: $(caps_json)"
		echo "data file: $([ -s "$DATA" ] && echo "$(( $(date +%s) - $(date -r "$DATA" +%s) )) s old" || echo missing)"
	} > "$DIAGFILE"
	result true "Report ready"
}
