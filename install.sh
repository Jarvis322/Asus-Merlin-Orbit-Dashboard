#!/bin/sh
# Installs or updates the dashboard on an Asuswrt-Merlin router. Run over SSH:
#   curl -fsSL https://raw.githubusercontent.com/Jarvis322/Asus-Merlin-Orbit-Dashboard/main/install.sh | sh
REPO="${REPO:-https://raw.githubusercontent.com/Jarvis322/Asus-Merlin-Orbit-Dashboard/main}"
DIR="/jffs/addons/rt-dashboard"
FILES="VERSION dashboard.asp rt-dashboard.sh rt-settings.sh rt-extras.sh rt-zapret.sh rtdash-map3d.js"

die() { echo "ERROR: $1" >&2; exit 1; }

[ -f /usr/sbin/helper.sh ] || die "this is not Asuswrt-Merlin (no /usr/sbin/helper.sh)"
nvram get rc_support | grep -qw am_addons || die "this firmware has no add-on pages (needs Asuswrt-Merlin 384.15 or newer)"
[ "$(nvram get jffs2_scripts)" = "1" ] || die "turn on 'Administration > System > Enable JFFS custom scripts and configs', reboot, then run this again"
which curl >/dev/null 2>&1 || die "curl is missing"
free_kb="$(df -k /jffs | awk 'NR==2{print $4}')"
[ "${free_kb:-0}" -ge 3072 ] || die "less than 3 MB free on /jffs"

mkdir -p "$DIR" || die "cannot create $DIR"
# Stock Merlin has no mktemp.
tmp="/tmp/rtdash-install.$$"
mkdir -m 700 "$tmp" || die "cannot create a temporary folder"
trap 'rm -rf "$tmp"' EXIT

# Everything is downloaded first, so a broken connection never leaves a mix of versions.
for f in $FILES; do
	echo "downloading $f"
	curl -fsSL --retry 2 -m 60 "$REPO/$f" -o "$tmp/$f" || die "download failed: $f"
	[ -s "$tmp/$f" ] || die "empty download: $f"
done
sh -n "$tmp/rt-dashboard.sh" || die "downloaded script is damaged"
sh -n "$tmp/rt-settings.sh" || die "downloaded script is damaged"
sh -n "$tmp/rt-extras.sh" || die "downloaded script is damaged"
sh -n "$tmp/rt-zapret.sh" || die "downloaded script is damaged"

for f in $FILES; do mv -f "$tmp/$f" "$DIR/$f" || die "cannot write $DIR/$f"; done
chmod 755 "$DIR/rt-dashboard.sh"
"$DIR/rt-dashboard.sh" install || die "installation failed, see the system log"

cat <<MSG

Done. Log in to the router and open the "Dashboard" tab.
Uninstall with: $DIR/rt-dashboard.sh uninstall
MSG
