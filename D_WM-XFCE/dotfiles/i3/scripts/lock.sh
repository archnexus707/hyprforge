#!/usr/bin/env bash
# lock.sh — neon lock screen (idea #21). Prefers i3lock-color (blur + mint ring);
# falls back to a themed plain i3lock, then a black one. VM-safe (no GPU needed).
set -uo pipefail
A="00ff9c"; BG="0a0a0f"; ERR="f7768e"

shot="/tmp/hyprforge-lock.png"
if command -v i3lock-color >/dev/null 2>&1 || i3lock --version 2>&1 | grep -qi color; then
	LOCK=i3lock
	command -v i3lock-color >/dev/null 2>&1 && LOCK=i3lock-color
	# dim + pixelate the current screen as the lock background
	if command -v maim >/dev/null 2>&1 && command -v convert >/dev/null 2>&1; then
		maim -u "$shot" 2>/dev/null && convert "$shot" -scale 10% -scale 1000% -fill "#0a0a0f66" -colorize 20% "$shot" 2>/dev/null
	fi
	exec "$LOCK" \
		${shot:+-i "$shot"} \
		--clock --indicator \
		--ring-color=$A --inside-color=${BG}cc --line-uses-ring \
		--keyhl-color=$A --bshl-color=$ERR \
		--ring-ver-color=$A --ring-wrong-color=$ERR \
		--verif-color=$BG --wrong-color=$ERR --time-color=$A --date-color=$A \
		--greeter-text="hyprforge · locked" --greeter-color=$A \
		--radius=110 --ring-width=8 --time-str="%H:%M" --date-str="%a %d %b"
else
	exec i3lock -c "$BG"
fi
