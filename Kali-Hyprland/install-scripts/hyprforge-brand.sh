#!/usr/bin/env bash
# hyprforge-brand.sh — layer the hyprforge neon brand over the JaKooLit dots
# (ideas #31-35). Idempotent. Writes a UserConfig override sourced LAST (Hyprland
# is "last wins"), installs the shared palette + hyprforge CLI on Wayland, and
# wires the control center + wallpaper binds.
set -uo pipefail

c()  { printf '\e[38;2;0;255;156m%s\e[0m\n' "$*"; }
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/../.." && pwd)"
UC="$HOME/.config/hypr/UserConfigs"
SETTINGS="$UC/UserSettings.conf"
BRAND="$UC/hyprforge-brand.conf"
mkdir -p "$UC" "$HOME/.config/hyprforge" "$HOME/.local/bin"

# ── 1. brand override conf ────────────────────────────────────────────────────
cat > "$BRAND" <<'HYPR'
# hyprforge-brand.conf — auto-generated. Neon #00ff9c heartbeat over the base dots.
# Sourced LAST from UserSettings.conf so these win on any collision.

general {
    col.active_border   = rgba(00ff9cff) rgba(00d4ffff) 45deg
    col.inactive_border = rgba(161622aa)
    gaps_in  = 6
    gaps_out = 12
    border_size = 2
}

decoration {
    rounding = 10
    blur {
        enabled = true
        size = 6
        passes = 3
        new_optimizations = true
        ignore_opacity = true
    }
}

animations {
    enabled = yes
    bezier   = hfSnap, 0.05, 0.9, 0.1, 1.05
    bezier   = hfEase, 0.16, 1, 0.3, 1
    animation = windows,     1, 4, hfSnap, slide
    animation = windowsOut,  1, 4, hfEase, slide
    animation = fade,        1, 5, default
    animation = border,      1, 8, default
    animation = workspaces,  1, 5, hfEase, slide
}

# brand bindings (SUPER used directly so we don't depend on $mainMod)
bind = SUPER, C, exec, archnexus-control
bind = SUPER SHIFT, W, exec, hyprforge-wall pick
bind = SUPER SHIFT, Return, exec, hyprforge-wall random
bind = SUPER, slash, exec, archnexus-cheatsheet

# restore last wallpaper on launch (swww)
exec-once = hyprforge-wall restore
HYPR
c "▸ wrote $BRAND"

# ── 2. source it LAST from UserSettings.conf ──────────────────────────────────
touch "$SETTINGS"
if ! grep -q 'hyprforge-brand.conf' "$SETTINGS"; then
    printf '\n# hyprforge brand override (last wins)\nsource = %s\n' "$BRAND" >> "$SETTINGS"
    c "▸ sourced brand override from UserSettings.conf"
else
    c "▸ brand override already sourced (idempotent)"
fi

# ── 3. shared palette + hyprforge CLI on Wayland ──────────────────────────────
cp -a "$REPO_ROOT/shared/palette.sh" "$REPO_ROOT/shared/palette.rasi" "$REPO_ROOT/shared/i18n.sh" "$HOME/.config/hyprforge/" 2>/dev/null || true
if [ -d "$REPO_ROOT/shared/wallpapers" ]; then
    mkdir -p "$HOME/.config/hyprforge/wallpapers"
    cp -an "$REPO_ROOT/shared/wallpapers/." "$HOME/.config/hyprforge/wallpapers/" 2>/dev/null || true
fi
install -m755 "$REPO_ROOT/hyprforge" "$HOME/.local/bin/hyprforge" 2>/dev/null || true
for t in "$REPO_ROOT"/shared/tools/*; do
    [ -f "$t" ] && install -m755 "$t" "$HOME/.local/bin/$(basename "$t")" 2>/dev/null || true
done
c "▸ installed hyprforge CLI + palette (swww wallpapers, theme switcher)"

# ── 4. hyprlock neon accents (guarded — only if a hyprlock config exists) ─────
HYPRLOCK="$HOME/.config/hypr/hyprlock.conf"
if [ -f "$HYPRLOCK" ] && ! grep -q 'hyprforge-accent' "$HYPRLOCK"; then
    cp -a "$HYPRLOCK" "$HYPRLOCK.bak.$(date +%s)"
    # retint ring/check colours toward the mint brand without rewriting the layout
    sed -i -E 's/(check_color *= *)rgb[a]?\([0-9a-fA-F, ]*\)/\1rgb(00ff9c) # hyprforge-accent/; \
               s/(inner_color *= *)rgb[a]?\([0-9a-fA-F, ]*\)/\1rgba(0a0a0fcc) # hyprforge-accent/' "$HYPRLOCK" 2>/dev/null || true
    c "▸ retinted hyprlock toward the brand"
fi

c "▸ hyprforge brand applied — reload:  hyprctl reload"
