# Contributing to hyprforge

Thanks for wanting to sharpen the rice. This is a dual-stack monorepo — **Kali-Hyprland**
(Wayland) and **D_WM-XFCE** (X11) — with a `shared/` layer that both read.

## Ground rules

- **One neon heartbeat.** The brand accent is `#00ff9c`. New UI reads its colours from
  `shared/palette.sh` / `shared/palette.rasi` (or the installed `~/.config/hyprforge/palette.*`).
  Don't hardcode a different accent.
- **Idempotent installers.** Every `install-scripts/*.sh` must be safe to re-run. Back up
  before you overwrite; never delete a user's file without a `.bak`.
- **Degrade gracefully.** Optional deps (greenclip, xidlehook, swww, i3lock-color…) are
  guarded with `command -v`. The rice must still work without them.
- **Both stacks or say which.** If a feature only fits one WM, scope it to that folder and
  note it. Muscle-memory keybinds should mirror across stacks where possible.

## Before you open a PR

```bash
# syntax + lint (what CI runs)
find . -name '*.sh' -o -name 'hyprforge' -o -path '*/bin/archnexus-*' | while read -r f; do bash -n "$f"; done
shellcheck -S warning -e SC1090,SC1091 <your changed scripts>
```

- Add your idea to [`IDEAS.md`](IDEAS.md) (or tick one off — grab a `☐`).
- Keep commits scoped and conventional: `feat(xfce): …`, `fix(hyprland): …`, `docs: …`.
- New `bin/archnexus-*` tools auto-deploy via `cli-tools.sh` — just drop them in.

## Where things live

| Path | What |
|------|------|
| `shared/palette.*` | brand single-source-of-truth |
| `shared/tools/` | cross-stack CLI (`hyprforge-*`) |
| `shared/wallpapers/` | curated in-repo set (optimized) |
| `D_WM-XFCE/dotfiles/` | i3 / rofi / picom / kitty / dunst configs + `i3/scripts/` |
| `Kali-Hyprland/install-scripts/bin/` | the `archnexus-*` helper suite |
| `Kali-Hyprland/install-scripts/hyprforge-brand.sh` | the Wayland brand override layer |

Licensed GPL-3.0. By contributing you agree your work ships under it.
