#!/bin/bash
dir="$HOME/Pictures/Screenshots"
mkdir -p "$dir"
file="$dir/captura_$(date +%Y-%m-%d_%H-%M-%S).png"
if [ "$1" = "area" ]; then
  geom=$(slurp) || exit 0
  grim -g "$geom" "$file"
else
  grim "$file"
fi
wl-copy < "$file"
notify-send "Captura guardada" "$file"
