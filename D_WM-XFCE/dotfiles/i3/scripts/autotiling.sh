#!/usr/bin/env bash
# autotiling.sh — split the NEXT container along the longer edge of the focused
# window, so new windows always tile sensibly (idea #14). Pure i3-msg + jq, no deps
# beyond what the rice already ships. Started from i3 `exec_always`.
#
# Toggle off/on live:  touch/rm ~/.cache/hyprforge/autotiling.off
set -uo pipefail
command -v jq >/dev/null 2>&1 || exit 0
OFF="$HOME/.cache/hyprforge/autotiling.off"

# On any focus/window change, look at the focused node and set split direction.
i3-msg -t subscribe -m '[ "window", "binding" ]' 2>/dev/null | while read -r _; do
	[ -f "$OFF" ] && continue
	read -r w h fs layout < <(
		i3-msg -t get_tree 2>/dev/null | jq -r '
			recurse(.nodes[]?, .floating_nodes[]?)
			| select(.focused == true)
			| "\(.rect.width) \(.rect.height) \(.fullscreen_mode) \(.parent_layout // "splith")"' 2>/dev/null
	) || continue
	[ -z "${w:-}" ] && continue
	[ "${fs:-0}" != "0" ] && continue                 # don't fight fullscreen
	case "$layout" in stacked|tabbed) continue;; esac  # respect manual layouts
	if [ "$w" -gt "$h" ]; then i3-msg split horizontal >/dev/null 2>&1
	else i3-msg split vertical >/dev/null 2>&1; fi
done
