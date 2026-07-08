#!/usr/bin/env bash
# bootstrap.sh — the zero-decision entry point.
#
# Detects whether you're on bare metal (→ Hyprland/Wayland) or in a VM
# (→ i3wm+XFCE/X11) and launches the right installer. Ask nothing the machine
# can answer for you (idea #4).
#
#   ./bootstrap.sh              auto-detect and install
#   ./bootstrap.sh --hyprland   force the Wayland stack
#   ./bootstrap.sh --xfce       force the X11 stack
#   ./bootstrap.sh --dry        just print what it would do
set -uo pipefail

ROOT="$(cd "$(dirname "$(readlink -f "$0")")" && pwd)"
source "$ROOT/shared/palette.sh" 2>/dev/null || true
c()  { printf '\e[38;2;0;255;156m%s\e[0m\n' "$*"; }
dim(){ printf '\e[38;2;122;136;184m%s\e[0m\n' "$*"; }

force=""; dry=0
for a in "$@"; do case "$a" in
	--hyprland) force=hyprland ;; --xfce) force=xfce ;; --dry) dry=1 ;;
	-h|--help) sed -n '2,13p' "$0" | sed 's/^# \{0,1\}//'; exit 0 ;;
esac; done

virt="$(systemd-detect-virt 2>/dev/null || echo unknown)"
gpu="$( { lspci 2>/dev/null || true; } | grep -iE 'vga|3d|display' | head -1)"

decide() {
	[ -n "$force" ] && { echo "$force"; return; }
	# README rule: only confirmed bare metal (virt == none) gets Wayland/Hyprland.
	# Anything else — a detected VM *or* an undeterminable environment — takes the
	# safe X11 stack that needs no GPU.
	if [ "$virt" = "none" ]; then echo hyprland; else echo xfce; fi
}
stack="$(decide)"

c "╔══════════════════════════════════════════════════════════╗"
c "║  hyprforge · bootstrap                                    ║"
c "╚══════════════════════════════════════════════════════════╝"
dim "  virtualization : $virt"
dim "  gpu            : ${gpu:-unknown}"
if [ "$stack" = hyprland ]; then
	c  "  → bare metal detected: installing Kali-Hyprland (Wayland)"
	dir="Kali-Hyprland"
else
	c  "  → virtual machine detected: installing D_WM-XFCE (X11, VM-safe)"
	dir="D_WM-XFCE"
fi

if [ "$dry" = 1 ]; then dim "  (dry run — would run: cd $dir && ./install.sh)"; exit 0; fi
cd "$ROOT/$dir" && exec ./install.sh
