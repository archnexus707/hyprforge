#!/usr/bin/env bash
# powermenu.sh — themed rofi power menu (idea #11). Lock / logout / suspend / reboot / off.
set -uo pipefail
theme="$HOME/.config/rofi/theme.rasi"

opt_lock=" Lock"; opt_logout=" Logout"; opt_suspend=" Suspend"
opt_reboot=" Reboot"; opt_shutdown=" Shutdown"; opt_cancel=" Cancel"

chosen=$(printf '%s\n' "$opt_lock" "$opt_logout" "$opt_suspend" "$opt_reboot" "$opt_shutdown" "$opt_cancel" \
	| rofi -dmenu -i -p ' power' -theme "$theme" \
	       -theme-str 'window{width:280px;} listview{lines:6;} element-text{horizontal-align:0.0;}')

case "$chosen" in
	"$opt_lock")     exec "$HOME/.config/i3/scripts/lock.sh" ;;
	"$opt_logout")   i3-msg exit ;;
	"$opt_suspend")  "$HOME/.config/i3/scripts/lock.sh" & systemctl suspend ;;
	"$opt_reboot")   systemctl reboot ;;
	"$opt_shutdown") systemctl poweroff ;;
	*) exit 0 ;;
esac
