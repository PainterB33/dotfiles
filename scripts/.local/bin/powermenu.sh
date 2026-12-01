#!/bin/bash
if pgrep -x wofi > /dev/null; then pkill wofi; exit 0; fi
opciones="Apagar\nReiniciar\nSuspender\nBloquear\nCerrar sesión"
eleccion=$(echo -e "$opciones" | wofi --dmenu --prompt "Sesión" --width 320 --height 280 --cache-file /dev/null)
case "$eleccion" in
  "Apagar") systemctl poweroff ;;
  "Reiniciar") systemctl reboot ;;
  "Suspender") systemctl suspend ;;
  "Bloquear") swaylock -f ;;
  "Cerrar sesión") hyprctl dispatch exit ;;
esac
