#!/usr/bin/env bash
# generate-showcase.sh — scripted screenshots of the live rice for the README
# gallery (idea #50). Captures desktop, rofi, control center, and a terminal, then
# stitches a montage into assets/. Run inside a running session.
#   generate-showcase.sh [OUTDIR]     default: assets/
set -uo pipefail
OUT="${1:-assets}"; mkdir -p "$OUT"
c(){ printf '\e[38;2;0;255;156m%s\e[0m\n' "$*"; }
is_wayland(){ [ -n "${WAYLAND_DISPLAY:-}" ] || [ "${XDG_SESSION_TYPE:-}" = wayland ]; }

shot() { # shot <file>  — full-screen grab, backend-aware
	if is_wayland; then
		command -v grim >/dev/null 2>&1 && grim "$1" || { command -v hyprshot >/dev/null 2>&1 && hyprshot -m output -o "$(dirname "$1")" -f "$(basename "$1")"; }
	else
		command -v maim >/dev/null 2>&1 && maim -u "$1" || import -window root "$1"
	fi
}

c "▸ capturing desktop (clean)…"
shot "$OUT/showcase-desktop.png"; sleep 1

c "▸ launching + capturing rofi…"
( hyprforge-wall pick >/dev/null 2>&1 & ) ; sleep 1
shot "$OUT/showcase-rofi.png"
pkill -x rofi 2>/dev/null; pkill -x fuzzel 2>/dev/null || true; sleep 0.5

c "▸ capturing a terminal (fastfetch)…"
( ${TERMINAL:-kitty} -e sh -c 'fastfetch; sleep 4' >/dev/null 2>&1 & ) ; sleep 1.5
shot "$OUT/showcase-terminal.png"

# montage if imagemagick present
if command -v magick >/dev/null 2>&1 || command -v montage >/dev/null 2>&1; then
	M=magick; command -v montage >/dev/null 2>&1 && M=montage
	c "▸ stitching gallery montage…"
	if [ "$M" = montage ]; then
		montage "$OUT"/showcase-{desktop,rofi,terminal}.png -tile 3x1 -geometry '600x+8+8' -background '#0a0a0f' "$OUT/showcase-gallery.png" 2>/dev/null || true
	else
		magick montage "$OUT"/showcase-{desktop,rofi,terminal}.png -tile 3x1 -geometry '600x+8+8' -background '#0a0a0f' "$OUT/showcase-gallery.png" 2>/dev/null || true
	fi
fi
c "▸ done → $OUT/ (showcase-desktop/rofi/terminal + gallery). Add to the README ◆ Gallery."
