#!/bin/sh
# Zapret guard: keeps the bypass running, checks that it really works and
# changes the strategy with a way back. Sourced by rt-dashboard.sh.

ZCONF="/opt/zapret/config"
ZSITES="${DIR}/zapret-sites"
ZEVENTS="${DIR}/zapret-events"
ZHEALTH="/tmp/.rtdash-zhealth"
ZFAILS="/tmp/.rtdash-zfails"
ZHEALED="/tmp/.rtdash-zhealed"
ZGUARD_LOCK="/tmp/.rtdash-zguard"
# Shared with zapret-gui, so two scripts never restart Zapret at once.
ZCONF_LOCK="/tmp/.zapret-gui.lock-conf"
# Reached without the bypass: when this fails too, the line is down, not Zapret.
ZCONTROL="www.google.com"
ZDEFAULT="discord.com"
ZEVERY=300

zapret_installed() { [ -x "$ZAPRET_INIT" ] && [ -f "$ZCONF" ]; }
zapret_wanted() { grep -q '^NFQWS_ENABLE=1' "$ZCONF" 2>/dev/null; }
zapret_rules() { iptables -t mangle -L -n 2>/dev/null | grep -c 'NFQUEUE.*num 200'; }

# blockcheck stops and starts Zapret itself and must be left alone.
zapret_blockcheck() {
	pid="$(cat /tmp/zapret-blockcheck.pid 2>/dev/null)"
	[ -n "$pid" ] && kill -0 "$pid" 2>/dev/null
}

zconf_lock() {
	i=0
	while ! mkdir "$ZCONF_LOCK" 2>/dev/null; do
		ts="$(cat "$ZCONF_LOCK/ts" 2>/dev/null)"
		[ -n "$ts" ] && [ $(( $(date +%s) - ts )) -gt 90 ] && { rm -rf "$ZCONF_LOCK"; continue; }
		i=$((i + 1)); [ "$i" -ge 20 ] && return 1
		sleep 1
	done
	date +%s > "$ZCONF_LOCK/ts"
}
zconf_unlock() { rm -rf "$ZCONF_LOCK"; }

zevent() { # $1=code
	echo "$(date +%s)|$1" >> "$ZEVENTS"
	tail -n 20 "$ZEVENTS" > "${ZEVENTS}.tmp" && mv -f "${ZEVENTS}.tmp" "$ZEVENTS"
	logger -t rt-dashboard "zapret guard: $1"
}

# ───────── Site test ─────────
zapret_sites() {
	if [ -f "$ZSITES" ]; then cat "$ZSITES"; else echo "$ZDEFAULT"; fi
}

# True when a TLS connection succeeds. Any HTTP status counts: a block shows up
# as a reset or a timeout, not as an error page.
site_opens() { # $1=domain, prints the time in ms
	out="$(curl -s -o /dev/null -m 8 -w '%{http_code} %{time_total}' "https://$1/" 2>/dev/null)"
	code="${out%% *}"
	[ -n "$code" ] && [ "$code" != "000" ] || return 1
	echo "${out#* }" | awk '{printf "%d", $1 * 1000}'
}

# Writes the result to $ZHEALTH. 0: at least one site opens. 1: none does.
# 2: the internet itself is unreachable, so nothing can be said.
zapret_probe() {
	list=""; good=0; total=0
	for site in $(zapret_sites); do
		total=$((total + 1))
		if ms="$(site_opens "$site")"; then ok=true; good=$((good + 1)); else ok=false; ms=null; fi
		list="${list}${list:+,}{\"d\":\"$(json_str "$site")\",\"ok\":${ok},\"ms\":${ms}}"
	done
	if [ "$total" -eq 0 ]; then state=unknown; rc=2
	elif [ "$good" -gt 0 ]; then state=ok; rc=0
	elif site_opens "$ZCONTROL" >/dev/null; then state=failing; rc=1
	else state=offline; rc=2
	fi
	printf '{"state":"%s","at":%s,"sites":[%s]}\n' "$state" "$(date +%s)" "$list" > "$ZHEALTH"
	return "$rc"
}

# ───────── Guard ─────────
# Brings back a stopped process or missing firewall rules.
zapret_heal() {
	pidof nfqws >/dev/null && [ "$(zapret_rules)" -gt 0 ] && return 0
	# One attempt per five minutes, so a broken setup is not restarted forever.
	[ $(( $(date +%s) - $(cat "$ZHEALED" 2>/dev/null || echo 0) )) -ge 300 ] || return 1
	date +%s > "$ZHEALED"
	zconf_lock || return 1
	if pidof nfqws >/dev/null; then
		"$ZAPRET_INIT" restart-fw >/dev/null 2>&1
		sleep 2
		[ "$(zapret_rules)" -gt 0 ] || "$ZAPRET_INIT" restart >/dev/null 2>&1
		zevent rules
	else
		"$ZAPRET_INIT" restart >/dev/null 2>&1
		zevent process
	fi
	zconf_unlock
}

zapret_notify() { # $1=en $2=tr
	[ -f "$NOTIFYCONF" ] && notify_wants zapret && notify_send "$(notify_text "$1" "$2")"
}

# Called once a minute.
zapret_guard() {
	zapret_installed || return 0
	mkdir "$ZGUARD_LOCK" 2>/dev/null || {
		[ $(( $(date +%s) - $(date -r "$ZGUARD_LOCK" +%s 2>/dev/null || echo 0) )) -gt 180 ] && rmdir "$ZGUARD_LOCK"
		return 0
	}
	if ! zapret_wanted || zapret_blockcheck; then
		rm -f "$ZHEALTH" "$ZFAILS"
	else
		zapret_heal
		at="$(sed -n 's/.*"at":\([0-9]*\).*/\1/p' "$ZHEALTH" 2>/dev/null)"
		fails="$(cat "$ZFAILS" 2>/dev/null || echo 0)"
		# While something is wrong, look every minute instead of every five.
		if [ "$fails" -gt 0 ] || [ $(( $(date +%s) - ${at:-0} )) -ge "$ZEVERY" ]; then
			zapret_probe; rc=$?
			if [ "$rc" = 0 ]; then
				if [ "$fails" -ge 3 ]; then
					zevent recovered
					zapret_notify "The Zapret bypass works again." "Zapret atlatması yeniden çalışıyor."
				fi
				rm -f "$ZFAILS"
			elif [ "$rc" = 1 ]; then
				fails=$((fails + 1)); echo "$fails" > "$ZFAILS"
				if [ "$fails" = 2 ] && zconf_lock; then
					"$ZAPRET_INIT" restart >/dev/null 2>&1
					zconf_unlock
					zevent restarted
				elif [ "$fails" = 3 ]; then
					zevent failing
					zapret_notify "Zapret is running but the test sites do not open. Try another strategy." "Zapret çalışıyor ama test siteleri açılmıyor. Başka bir strateji deneyin."
				fi
			fi
		fi
	fi
	rmdir "$ZGUARD_LOCK" 2>/dev/null
}

zapret_test() {
	zapret_installed || { fail "Zapret is not installed"; return; }
	zapret_probe
	case $? in
		0) rm -f "$ZFAILS"; result true "Test finished: the sites open" ;;
		1) result true "Test finished: the sites do not open" ;;
		*) result true "Test finished: the internet is unreachable" ;;
	esac
}

zapret_site() { # $1=add|del $2=domain
	domain="$(printf '%s' "$2" | tr 'A-Z' 'a-z')"
	if [ "${#domain}" -gt 253 ] || ! echo "$domain" | grep -qE '^([a-z0-9]([a-z0-9-]{0,61}[a-z0-9])?\.)+[a-z0-9-]{2,63}$'; then
		fail "Enter a domain such as example.com"; return
	fi
	[ -f "$ZSITES" ] || echo "$ZDEFAULT" > "$ZSITES"
	case "$1" in
		add)
			grep -qxF "$domain" "$ZSITES" && { fail "$domain is already in the list"; return; }
			[ "$(grep -c . "$ZSITES")" -lt 5 ] || { fail "Five test sites are enough"; return; }
			echo "$domain" >> "$ZSITES" ;;
		del)
			[ "$(grep -c . "$ZSITES")" -gt 1 ] || { fail "Keep at least one test site"; return; }
			grep -vxF "$domain" "$ZSITES" > "${ZSITES}.tmp"; mv -f "${ZSITES}.tmp" "$ZSITES" ;;
		*) fail "Unknown action"; return ;;
	esac
	rm -f "$ZHEALTH" "$ZFAILS"
	result true "Test sites saved"
}

# ───────── Strategy ─────────
# Names match the ones zapret-gui understands.
strategy_options() { # $1=name
	case "$1" in
		superonline) echo "--dpi-desync=fake --dpi-desync-fooling=md5sig --dpi-desync-ttl=6" ;;
		fake)        echo "--dpi-desync=fake --dpi-desync-ttl=4" ;;
		fakedsplit)  echo "--dpi-desync=fakedsplit --dpi-desync-ttl=4" ;;
		multisplit)  echo "--dpi-desync=multisplit" ;;
		*)           return 1 ;;
	esac
}

# Replaces the NFQWS_OPT block and the fields zapret-gui reads back.
write_strategy() { # $1=name
	opts="$(strategy_options "$1")" || return 1
	ports="$(sed -n 's/^NFQWS_PORTS_TCP=//p' "$ZCONF" | tail -1)"
	ttl="$(echo "$opts" | sed -n 's/.*ttl=\([0-9]*\).*/\1/p')"
	block="/tmp/rtdash-nfqws-opt.$$"
	{
		echo 'NFQWS_OPT="'
		for p in $(echo "${ports:-80,443}" | tr ',' ' '); do echo "--filter-tcp=$p $opts <HOSTLIST> --new"; done
		echo '"'
	} > "$block"
	awk -v f="$block" '/^ZG_(STRAT|TTL|CUSTOM)=/{next}
		/^NFQWS_OPT=/{while ((getline l < f) > 0) print l; if ($0 !~ /^NFQWS_OPT=".*"$/) skip=1; next}
		skip{if ($0 == "\"") skip=0; next}
		{print}' "$ZCONF" > "${ZCONF}.new"
	printf 'ZG_STRAT=%s\nZG_TTL=%s\nZG_CUSTOM=\n' "$1" "${ttl:-2}" >> "${ZCONF}.new"
	rm -f "$block"
	grep -q -- '--filter-tcp=' "${ZCONF}.new" && mv -f "${ZCONF}.new" "$ZCONF"
}

set_strategy() { # $1=name
	strategy_options "$1" >/dev/null || { fail "Unknown strategy"; return; }
	zapret_installed || { fail "Zapret is not installed"; return; }
	zapret_wanted || { fail "Start Zapret first"; return; }
	zapret_blockcheck && { fail "Wait for blockcheck to finish"; return; }
	zconf_lock || { fail "Zapret is busy, try again"; return; }
	backup="${DIR}/zapret-config.before-strategy"
	cp -p "$ZCONF" "$backup"
	ok=0
	if write_strategy "$1" && "$ZAPRET_INIT" restart >/dev/null 2>&1; then
		sleep 3
		pidof nfqws >/dev/null && [ "$(zapret_rules)" -gt 0 ] && zapret_probe && ok=1
	fi
	if [ "$ok" = 1 ]; then
		zconf_unlock
		rm -f "$ZFAILS"
		zevent "strategy-$1"
		result true "Strategy changed and the test sites open"
	else
		cp -p "$backup" "$ZCONF"
		"$ZAPRET_INIT" restart >/dev/null 2>&1
		zconf_unlock
		rm -f "$ZHEALTH"
		fail "The test sites did not open, so the old strategy was restored"
	fi
}

zapret_health_json() {
	zapret_installed || { printf 'null'; return; }
	last="$(cat "$ZHEALTH" 2>/dev/null)"
	events="$(tail -n 8 "$ZEVENTS" 2>/dev/null | awk -F'|' 'NF == 2 {printf "%s{\"t\":%d,\"what\":\"%s\"}", (n++ ? "," : ""), $1, $2}')"
	sites="$(zapret_sites | awk '{printf "%s\"%s\"", (NR > 1 ? "," : ""), $0}')"
	printf '{"last":%s,"sites":[%s],"events":[%s]}' "${last:-null}" "$sites" "$events"
}
