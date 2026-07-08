#!/usr/bin/env bash
# gaps-toggle.sh — flip gaps between "on" (12/6) and "zero" for a monocle feel (#15).
set -uo pipefail
STATE="$HOME/.cache/hyprforge/gaps.off"; mkdir -p "$(dirname "$STATE")"
if [ -f "$STATE" ]; then
	i3-msg "gaps inner all set 12; gaps outer all set 6" >/dev/null; rm -f "$STATE"
else
	i3-msg "gaps inner all set 0; gaps outer all set 0" >/dev/null; touch "$STATE"
fi
