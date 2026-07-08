# hyprforge keybinds

> Auto-generated from the real configs by `hyprforge cheatsheet --md`. Both stacks mirror each other so muscle-memory transfers.

## D_WM-XFCE (i3wm)

| Keys | Action |
|------|--------|
| `Super+Return` | exec kitty |
| `Super+r` | exec --no-startup-id rofi -show drun |
| `Super+d` | exec --no-startup-id rofi -show drun |
| `Super+Tab` | exec --no-startup-id rofi -show window |
| `Super+e` | exec thunar |
| `Super+b` | exec firefox |
| `Super+q` | kill |
| `Super+f` | fullscreen toggle |
| `Super+space` | floating toggle |
| `Super+Shift+space` | focus mode_toggle |
| `Super+h` | focus left |
| `Super+j` | focus down |
| `Super+k` | focus up |
| `Super+semicolon` | focus right |
| `Super+Left` | focus left |
| `Super+Down` | focus down |
| `Super+Up` | focus up |
| `Super+Right` | focus right |
| `Super+Shift+h` | move left |
| `Super+Shift+j` | move down |
| `Super+Shift+k` | move up |
| `Super+Shift+semicolon` | move right |
| `Super+Shift+Left` | move left |
| `Super+Shift+Down` | move down |
| `Super+Shift+Up` | move up |
| `Super+Shift+Right` | move right |
| `Super+s` | layout stacking |
| `Super+w` | layout tabbed |
| `Super+Shift+v` | split h |
| `Super+v` | split v |
| `Super+1` | workspace $ws1 |
| `Super+2` | workspace $ws2 |
| `Super+3` | workspace $ws3 |
| `Super+4` | workspace $ws4 |
| `Super+5` | workspace $ws5 |
| `Super+6` | workspace $ws6 |
| `Super+7` | workspace $ws7 |
| `Super+8` | workspace $ws8 |
| `Super+9` | workspace $ws9 |
| `Super+0` | workspace $ws10 |
| `Super+Shift+1` | move container to workspace $ws1 |
| `Super+Shift+2` | move container to workspace $ws2 |
| `Super+Shift+3` | move container to workspace $ws3 |
| `Super+Shift+4` | move container to workspace $ws4 |
| `Super+Shift+5` | move container to workspace $ws5 |
| `Super+Shift+6` | move container to workspace $ws6 |
| `Super+Shift+7` | move container to workspace $ws7 |
| `Super+Shift+8` | move container to workspace $ws8 |
| `Super+Shift+9` | move container to workspace $ws9 |
| `Super+Shift+0` | move container to workspace $ws10 |
| `Super+Shift+c` | reload |
| `Super+Shift+r` | restart |
| `Super+Shift+q` | exec --no-startup-id ~/.config/i3/logout-menu.sh |
| `h` | resize shrink width 10 px or 10 ppt |
| `j` | resize grow height 10 px or 10 ppt |
| `k` | resize shrink height 10 px or 10 ppt |
| `l` | resize grow width 10 px or 10 ppt |
| `Left` | resize shrink width 10 px or 10 ppt |
| `Down` | resize grow height 10 px or 10 ppt |
| `Up` | resize shrink height 10 px or 10 ppt |
| `Right` | resize grow width 10 px or 10 ppt |
| `Escape` | mode "default" |
| `Return` | mode "default" |
| `Super+t` | mode "resize" |
| `XF86AudioRaiseVolume` | exec --no-startup-id ~/.config/i3/scripts/osd.sh vol up |
| `XF86AudioLowerVolume` | exec --no-startup-id ~/.config/i3/scripts/osd.sh vol down |
| `XF86AudioMute` | exec --no-startup-id ~/.config/i3/scripts/osd.sh vol mute |
| `XF86AudioPlay` | exec --no-startup-id playerctl play-pause |
| `XF86AudioNext` | exec --no-startup-id playerctl next |
| `XF86AudioPrev` | exec --no-startup-id playerctl previous |
| `XF86MonBrightnessUp` | exec --no-startup-id ~/.config/i3/scripts/osd.sh bright up |
| `XF86MonBrightnessDown` | exec --no-startup-id ~/.config/i3/scripts/osd.sh bright down |
| `Print` | exec --no-startup-id ~/.config/i3/scripts/screenshot.sh area |
| `Super+Print` | exec --no-startup-id ~/.config/i3/scripts/screenshot.sh window |
| `Shift+Print` | exec --no-startup-id ~/.config/i3/scripts/screenshot.sh full |
| `Super+Shift+s` | exec --no-startup-id ~/.config/i3/scripts/screenshot.sh edit |
| `Super+l` | exec --no-startup-id ~/.config/i3/scripts/lock.sh |
| `Super+Escape` | exec --no-startup-id ~/.config/i3/scripts/powermenu.sh |
| `Super+slash` | exec --no-startup-id hyprforge cheatsheet |
| `Super+Shift+w` | exec --no-startup-id hyprforge-wall pick |
| `Super+Shift+Return` | exec --no-startup-id hyprforge-wall random |
| `Super+g` | exec --no-startup-id ~/.config/i3/scripts/gaps-toggle.sh |
| `Super+a` | exec --no-startup-id sh -c 'f=~/.cache/hyprforge/autotiling.off; [ -f "$f" ] && rm "$f" || touch "$f"' |
| `Super+n` | exec --no-startup-id ~/.config/i3/scripts/nightlight.sh |
| `Super+c` | exec --no-startup-id sh -c 'rofi -modi "clipboard:greenclip print" -show clipboard -run-command "{cmd}"' |
| `Super+grave` | exec --no-startup-id sh -c 'i3-msg "[instance=dropterm] scratchpad show" || kitty --class dropterm' |
| `Super+Ctrl+c` | exec --no-startup-id ~/.config/i3/scripts/layout.sh coding |
| `Super+Ctrl+b` | exec --no-startup-id ~/.config/i3/scripts/layout.sh browsing |
| `Super+Ctrl+p` | exec --no-startup-id ~/.config/i3/scripts/layout.sh pentest |
| `Super+Ctrl+g` | exec --no-startup-id hyprforge-perf cycle |
| `Super+Ctrl+plus` | exec --no-startup-id hyprforge-a11y scale 1.25 |
| `Super+Ctrl+minus` | exec --no-startup-id hyprforge-a11y scale 1.0 |
| `Super+Ctrl+h` | exec --no-startup-id sh -c 'hyprforge-a11y contrast on' |

## Kali-Hyprland (Hyprland) — hyprforge brand binds

| Keys | Action |
|------|--------|
| `SUPER + C` | exec, archnexus-control |
| `SUPER SHIFT + W` | exec, hyprforge-wall pick |
| `SUPER SHIFT + Return` | exec, hyprforge-wall random |
| `SUPER + slash` | exec, archnexus-cheatsheet |

*Plus the full JaKooLit Hyprland default binds. Run `hyprforge cheatsheet` in-session for the always-live overlay.*
