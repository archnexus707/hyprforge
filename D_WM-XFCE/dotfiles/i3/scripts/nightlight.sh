#!/usr/bin/env bash
# nightlight.sh — toggle a warm night filter (idea #24). redshift/gammastep/xsct.
set -uo pipefail
STATE="$HOME/.cache/hyprforge/nightlight.on"; mkdir -p "$(dirname "$STATE")"
note() { command -v dunstify >/dev/null 2>&1 && dunstify -a hyprforge -r 3001 -t 1200 "$@" || true; }
warm() {
	if   command -v redshift  >/dev/null 2>&1; then redshift -P -O 3600 >/dev/null 2>&1
	elif command -v gammastep >/dev/null 2>&1; then gammastep -P -O 3600 >/dev/null 2>&1
	elif command -v xsct      >/dev/null 2>&1; then xsct 3600 >/dev/null 2>&1
	else return 1; fi
}
cool() {
	command -v redshift  >/dev/null 2>&1 && redshift -x >/dev/null 2>&1
	command -v gammastep >/dev/null 2>&1 && gammastep -x >/dev/null 2>&1
	command -v xsct      >/dev/null 2>&1 && xsct 6500 >/dev/null 2>&1
	return 0
}
if [ -f "$STATE" ]; then cool; rm -f "$STATE"; note "󰃝 Night light" "off"
else warm && { touch "$STATE"; note "󰃝 Night light" "on · 3600K"; } || note "󰃝 Night light" "install redshift"; fi
