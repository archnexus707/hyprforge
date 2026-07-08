#!/usr/bin/env bash
# screenshot.sh — one screenshot suite (idea #17). area / window / full, each →
# clipboard AND ~/Pictures/Screenshots, with an editor hop when available.
#   screenshot.sh area | window | full | edit
set -uo pipefail
dir="$HOME/Pictures/Screenshots"; mkdir -p "$dir"
out="$dir/shot-$(date +%Y%m%d-%H%M%S).png"
notify() { if command -v hyprforge-notify >/dev/null 2>&1; then hyprforge-notify -i "$out" -r 4200 "󰄀 Screenshot" "$*"; else command -v dunstify >/dev/null 2>&1 && dunstify -a hyprforge -i "$out" "󰄀 Screenshot" "$*" || notify-send "Screenshot" "$*"; fi; }
clip()   { xclip -selection clipboard -t image/png -i "$out" 2>/dev/null; }

case "${1:-area}" in
	area)   maim -s -u "$out" || exit 0 ;;
	window) maim -i "$(xdotool getactivewindow)" "$out" || exit 0 ;;
	full)   maim -u "$out" || exit 0 ;;
	edit)   maim -s -u "$out" || exit 0
	        for e in swappy satty flameshot; do command -v "$e" >/dev/null 2>&1 && { [ "$e" = flameshot ] && flameshot gui || "$e" -f "$out"; break; }; done ;;
	*) echo "usage: screenshot.sh area|window|full|edit" >&2; exit 2 ;;
esac
[ -f "$out" ] && { clip; notify "saved → ${out/#$HOME/~}  ·  copied to clipboard"; }
