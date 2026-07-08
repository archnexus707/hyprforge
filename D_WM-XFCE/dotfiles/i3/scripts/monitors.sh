#!/usr/bin/env bash
# monitors.sh — per-monitor workspace auto-config (idea #30). Detects connected
# outputs with xrandr and pins workspaces 1-5 → primary, 6-10 → secondary (and
# spreads further outputs), so multi-head just works. Run from i3 exec_always.
#   monitors.sh          apply the mapping
#   monitors.sh mirror   duplicate primary onto all others
set -uo pipefail
command -v xrandr >/dev/null 2>&1 || exit 0

mapfile -t OUT < <(xrandr --query | awk '/ connected/{print $1}')
[ "${#OUT[@]}" -eq 0 ] && exit 0
PRIMARY="$(xrandr --query | awk '/ connected primary/{print $1; exit}')"
[ -z "$PRIMARY" ] && PRIMARY="${OUT[0]}"

if [ "${1:-}" = mirror ]; then
	for o in "${OUT[@]}"; do [ "$o" = "$PRIMARY" ] && continue; xrandr --output "$o" --same-as "$PRIMARY" 2>/dev/null; done
	exit 0
fi

# order: primary first, then the rest left→right
ORDER=("$PRIMARY"); for o in "${OUT[@]}"; do [ "$o" != "$PRIMARY" ] && ORDER+=("$o"); done

# lay outputs out in a row and assign 5 workspaces per head
prev=""
head=0
for o in "${ORDER[@]}"; do
	if [ -z "$prev" ]; then xrandr --output "$o" --auto --primary 2>/dev/null
	else xrandr --output "$o" --auto --right-of "$prev" 2>/dev/null; fi
	base=$((head*5))
	for n in 1 2 3 4 5; do
		ws=$((base+n))
		i3-msg "workspace number $ws; move workspace to output $o" >/dev/null 2>&1
	done
	prev="$o"; head=$((head+1))
done
i3-msg "workspace number 1" >/dev/null 2>&1
