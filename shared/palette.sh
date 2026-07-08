#!/usr/bin/env bash
# shared/palette.sh — hyprforge brand palette, the SINGLE source of truth.
#
# Both stacks source this so the neon heartbeat (#00ff9c) never drifts. Values are
# exported as HF_* so scripts, and generators (rofi/kitty/dunst/waybar/hyprlock),
# can read one file. Change a colour here → re-run `hyprforge theme apply`.
#
# Palette = cyberpunk mint over Tokyo-Night ink, with Catppuccin-friendly accents.

# ── brand ────────────────────────────────────────────────────────────────────
export HF_ACCENT="#00ff9c"   # the mint heartbeat
export HF_ACCENT2="#00d4ff"  # electric cyan (secondary)
export HF_ACCENT3="#bb9af7"  # mauve (tertiary / active)

# ── ink / surfaces ────────────────────────────────────────────────────────────
export HF_BG0="#0a0a0f"      # deepest
export HF_BG1="#0d0d14"      # base
export HF_BG2="#161622"      # raised
export HF_BG3="#1f1f30"      # overlay / selection base

# ── text ──────────────────────────────────────────────────────────────────────
export HF_FG0="#e6f0ff"      # brightest
export HF_FG1="#c0caf5"      # primary
export HF_FG2="#7a88b8"      # muted
export HF_FG3="#3b4261"      # faint / disabled

# ── semantic ──────────────────────────────────────────────────────────────────
export HF_OK="#00ff9c"
export HF_WARN="#e0af68"
export HF_ERR="#f7768e"
export HF_INFO="#7dcfff"

# ── typography ────────────────────────────────────────────────────────────────
export HF_FONT="JetBrainsMono Nerd Font"
export HF_FONT_SIZE="12"

# helper: strip the leading '#' (for tools that want bare hex)
hf_bare() { printf '%s' "${1#\#}"; }

# helper: ANSI truecolor escape for a #rrggbb value (foreground)
hf_ansi() {
	local hex="${1#\#}"
	printf '\e[38;2;%d;%d;%dm' "0x${hex:0:2}" "0x${hex:2:2}" "0x${hex:4:2}"
}
export -f hf_bare hf_ansi 2>/dev/null || true
