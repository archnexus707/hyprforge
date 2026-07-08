#!/usr/bin/env bash
# layout.sh — one-key window arrangements (idea #29). Opens a task-shaped layout on
# the current workspace so you start working, not arranging.
#   layout.sh coding | browsing | pentest | comms
set -uo pipefail
TERM_CMD="${TERMINAL:-kitty}"
BROWSER="${BROWSER:-firefox}"
ED="${VISUAL:-${EDITOR:-nvim}}"

sp() { i3-msg "exec --no-startup-id $*" >/dev/null 2>&1; sleep 0.4; }

case "${1:-coding}" in
	coding)
		# editor (60%) on the left, terminal split on the right
		sp "$TERM_CMD -e $ED"
		i3-msg 'split h' >/dev/null 2>&1; sleep 0.2
		sp "$TERM_CMD"
		i3-msg 'split v' >/dev/null 2>&1; sleep 0.2
		sp "$TERM_CMD -e sh -c 'command -v btop >/dev/null && btop || top'"
		i3-msg '[con_id=__focused__] resize set width 40 ppt' >/dev/null 2>&1 ;;
	browsing)
		sp "$BROWSER"
		i3-msg 'split h' >/dev/null 2>&1; sleep 0.2
		sp "$TERM_CMD"
		i3-msg '[class="(?i)'"$BROWSER"'"] resize set width 70 ppt' >/dev/null 2>&1 ;;
	pentest)
		# 2x2 grid of terminals primed for recon/exploit/listen/notes
		sp "$TERM_CMD --title recon"
		i3-msg 'split v' >/dev/null 2>&1; sleep 0.2; sp "$TERM_CMD --title listener"
		i3-msg 'focus left; split h' >/dev/null 2>&1; sleep 0.2; sp "$TERM_CMD --title exploit"
		i3-msg 'focus right; split h' >/dev/null 2>&1; sleep 0.2; sp "$TERM_CMD --title notes" ;;
	comms)
		sp "$TERM_CMD -e sh -c 'command -v weechat >/dev/null && weechat || command -v gomuks >/dev/null && gomuks || bash'"
		i3-msg 'split h' >/dev/null 2>&1; sleep 0.2; sp "$BROWSER" ;;
	*) echo "usage: layout.sh coding|browsing|pentest|comms" >&2; exit 2 ;;
esac
command -v dunstify >/dev/null 2>&1 && dunstify -a hyprforge -r 4100 -t 1500 "󰕮 Layout" "$1" || true
