<div align="center">

# `hyprforge` — 50 UX & Feature Ideas

**A living roadmap.** Every idea below is scoped to a stack (Hyprland / XFCE / shared)
and tagged with status. `✅ done` ships in this branch, `◧ partial`, `☐ planned`.

Brand law: one neon heartbeat — accent **`#00ff9c`**, vim keybinds, cyberpunk motion,
interactive tours, zero-surprise idempotent installers.

</div>

---

## ◆ Shared / brand (both WMs)

| # | Idea | Stack | Status |
|---|------|-------|--------|
| 1 | **Single-source brand palette** (`shared/palette.sh` + `.rasi` + `.env`) — one file both stacks read; kills the mint-vs-Tokyo-Night drift | shared | ✅ |
| 2 | **Unify rofi to the mint brand** (`#00ff9c`) across XFCE + Hyprland | shared | ✅ |
| 3 | **`hyprforge` top-level dispatcher** — one CLI that routes to either stack's tools + doctor + wall | shared | ✅ |
| 4 | **`bootstrap.sh`** — auto-detect virt (`systemd-detect-virt`) and pick the right stack | shared | ✅ |
| 5 | **`hyprforge-wall`** — rofi/CLI wallpaper picker with live thumbnails (swww on Wayland, feh on X11) | shared | ✅ |
| 6 | **Wallpaper pack builder** — reproducibly build the release tarball from `~/Pictures/wallpapers` | shared | ✅ |
| 7 | **Curated wallpaper preview set** committed in-repo (optimized) so the rice looks right pre-download | shared | ✅ |
| 8 | **Root `LICENSE` (GPL-3.0)** + `CONTRIBUTING` — open-source hygiene at the monorepo root | shared | ✅ |
| 9 | **CI: shellcheck + bashate** every script on push | shared | ✅ |
| 10 | **Keybind cheatsheet, one source** → generated for rofi (X11) *and* an overlay (Wayland) | shared | ◧ |

## ◆ D_WM-XFCE (i3wm · X11)

| # | Idea | Status |
|---|------|--------|
| 11 | **rofi power menu** (lock/logout/suspend/reboot/shutdown) — themed, icon-driven | ✅ |
| 12 | **rofi wallpaper mode** wired to `hyprforge-wall` | ✅ |
| 13 | **rofi keybind cheatsheet** (`SUPER+/`) — searchable list of every binding | ✅ |
| 14 | **Autotiling** — dynamic split direction based on window aspect (`SUPER+a` toggle) | ✅ |
| 15 | **Gaps toggle** (`SUPER+g`) + gaps resize mode | ✅ |
| 16 | **Scratchpad dropdown terminal** (`SUPER+grave`) | ✅ |
| 17 | **Screenshot suite** — area/window/full → clipboard + save + annotate (maim + swappy) | ✅ |
| 18 | **Clipboard history** (greenclip + rofi, `SUPER+c`) | ✅ |
| 19 | **Wallpaper cycle on login** + random hotkey (`SUPER+Shift+w`) | ✅ |
| 20 | **Richer status bar** — i3blocks neon modules (cpu/mem/net/vol/bat/clock/updates) | ✅ |
| 21 | **i3lock-color** neon lock (blur + ring) replacing plain black | ✅ |
| 22 | **Idle daemon** (xidlehook) → dim → lock → dpms | ✅ |
| 23 | **Volume/brightness OSD** via dunst progress notifications | ✅ |
| 24 | **Night-light toggle** (redshift, `SUPER+n`) | ✅ |
| 25 | **picom tuning** — animations, rounded corners, blur, fade profiles (metal vs VM) | ◧ |
| 26 | **Assign + icon polish** for workspaces, per-app rules | ✅ |
| 27 | **kitty** — ligatures, tabs, neon tab bar, key hints | ✅ |
| 28 | **zsh** — mint p10k prompt, cyberpunk aliases, fzf, zoxide | ◧ |
| 29 | **Layout presets** — coding / browsing / pentest window arrangements | ☐ |
| 30 | **Per-monitor workspaces** auto-config (xrandr detect) | ☐ |

## ◆ Kali-Hyprland (Hyprland · Wayland)

| # | Idea | Status |
|---|------|--------|
| 31 | **Brand override layer** — a drop-in `hyprforge.conf` sourced *after* JaKooLit dots (accent, gaps, animations) | ✅ |
| 32 | **Waybar custom modules** driven by the `archnexus-*` tools (theme, nightlight, updates, vpn, recording) | ✅ |
| 33 | **`hyprforge-wall` via swww** with transition effects | ✅ |
| 34 | **hyprlock neon theme** (blur, ring, brand accent) | ✅ |
| 35 | **Control center** — one rofi/menu launching every `archnexus-*` tool | ✅ |
| 36 | **`archnexus-vpn`** — new tool (Kali-relevant): toggle/status OpenVPN/WireGuard in the bar | ✅ |
| 37 | **`archnexus-pentest`** — quick-launch pentest workspace (terminals + tools tiled) | ✅ |
| 38 | **hypridle profiles** — presentation / battery / paranoid | ✅ |
| 39 | **Cheatsheet generator** — parse keybinds.conf → pretty overlay | ◧ |
| 40 | **Screenshot/OCR/record** polish + unified notifications | ◧ |

## ◆ Cross-cutting UX & quality

| # | Idea | Status |
|---|------|--------|
| 41 | **First-run onboarding wizard** — pick theme + wallpaper + profile | ◧ |
| 42 | **Unified `doctor`** — one entry, both stacks, colorized pass/fail + fix hints | ◧ |
| 43 | **Update checker** — `hyprforge update` compares repo HEAD, notifies in bar | ✅ |
| 44 | **Dotfiles backup/restore** — timestamped snapshot before install | ✅ |
| 45 | **Theme switcher** — `hyprforge theme <name>` retints rofi/kitty/dunst/wallpaper together | ✅ |
| 46 | **Performance profiles** — gaming / battery / balanced (cpu governor + compositor) | ☐ |
| 47 | **Accessibility** — font scaling + high-contrast palette variant | ☐ |
| 48 | **Localization** — finish the `.es` parity, add a `LANG` switch | ☐ |
| 49 | **`--help`/usage** on every tool + generated man-style reference | ◧ |
| 50 | **Showcase generator** — scripted screenshots → `assets/` for the README gallery | ☐ |

---

*Status legend: ✅ shipped · ◧ partial/foundation laid · ☐ planned. PRs welcome — pick a ☐.*
