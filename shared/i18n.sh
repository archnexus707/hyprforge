#!/usr/bin/env bash
# shared/i18n.sh — tiny localization layer (idea #48). Source it, then call `hf_t KEY`.
# Language from ~/.config/hyprforge/lang (en|es), overridable with HF_LANG or $LANG.
# Add strings to the tables below; unknown keys fall back to the key itself.

HF_LANG="${HF_LANG:-$(cat "$HOME/.config/hyprforge/lang" 2>/dev/null || true)}"
[ -z "$HF_LANG" ] && case "${LANG:-}" in es*) HF_LANG=es;; *) HF_LANG=en;; esac

# en strings (the keys)
hf__en() { case "$1" in
	welcome)     echo "Welcome to hyprforge — forged for the rebels." ;;
	pick_theme)  echo "Pick a theme" ;;
	pick_wall)   echo "Pick a wallpaper" ;;
	pick_perf)   echo "Performance profile" ;;
	done)        echo "All set. Super+/ for keybinds, Super+C for the control center." ;;
	wallpaper)   echo "Wallpaper" ;;
	theme)       echo "Theme" ;;
	vpn)         echo "VPN toggle" ;;
	control)     echo "Control center" ;;
	updates)     echo "Check updates" ;;
	power)       echo "Power menu" ;;
	*)           echo "$1" ;;
esac; }
# es strings
hf__es() { case "$1" in
	welcome)     echo "Bienvenido a hyprforge — forjado para los rebeldes." ;;
	pick_theme)  echo "Elige un tema" ;;
	pick_wall)   echo "Elige un fondo" ;;
	pick_perf)   echo "Perfil de rendimiento" ;;
	done)        echo "Listo. Super+/ para atajos, Super+C para el centro de control." ;;
	wallpaper)   echo "Fondo de pantalla" ;;
	theme)       echo "Tema" ;;
	vpn)         echo "Alternar VPN" ;;
	control)     echo "Centro de control" ;;
	updates)     echo "Buscar actualizaciones" ;;
	power)       echo "Menú de apagado" ;;
	*)           hf__en "$1" ;;
esac; }

hf_t() { case "$HF_LANG" in es) hf__es "$1";; *) hf__en "$1";; esac; }
