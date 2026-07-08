#!/usr/bin/env bash
# osd.sh — neon on-screen display for volume & brightness via dunst progress
# notifications (idea #23). Replaces silent media-key presses with a mint bar.
#   osd.sh vol up|down|mute   ·   osd.sh bright up|down
set -uo pipefail
ACCENT="#00ff9c"
show() { # show <id> <icon> <label> <percent>
	if command -v dunstify >/dev/null 2>&1; then
		dunstify -a hyprforge -r "$1" -t 1200 -h "int:value:$4" \
			-h "string:hlcolor:$ACCENT" "$2  $3" "$4%"
	else
		command -v notify-send >/dev/null && notify-send -t 1200 "$2 $3" "$4%"
	fi
}
case "${1:-}" in
	vol)
		case "${2:-}" in
			up)   pactl set-sink-mute @DEFAULT_SINK@ 0; pactl set-sink-volume @DEFAULT_SINK@ +5% ;;
			down) pactl set-sink-mute @DEFAULT_SINK@ 0; pactl set-sink-volume @DEFAULT_SINK@ -5% ;;
			mute) pactl set-sink-mute @DEFAULT_SINK@ toggle ;;
		esac
		muted=$(pactl get-sink-mute @DEFAULT_SINK@ 2>/dev/null | grep -q yes && echo 1 || echo 0)
		p=$(pactl get-sink-volume @DEFAULT_SINK@ 2>/dev/null | grep -oP '\d+(?=%)' | head -1)
		[ "$muted" = 1 ] && show 2593 "󰝟" "muted" "0" || show 2593 "󰕾" "volume" "${p:-0}" ;;
	bright)
		case "${2:-}" in up) brightnessctl set +10% ;; down) brightnessctl set 10%- ;; esac
		cur=$(brightnessctl get 2>/dev/null); max=$(brightnessctl max 2>/dev/null)
		[ -n "$max" ] && [ "$max" -gt 0 ] && p=$(( cur * 100 / max )) || p=0
		show 2594 "󰃟" "brightness" "$p" ;;
	*) echo "usage: osd.sh vol up|down|mute | bright up|down" >&2; exit 2 ;;
esac
