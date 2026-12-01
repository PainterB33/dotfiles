#!/bin/bash
# Instala el tema GTK Dracula con acento verde salvia
set -e
mkdir -p ~/.themes
cd /tmp
curl -fL -o dracula-gtk.zip https://github.com/dracula/gtk/archive/master.zip
unzip -o dracula-gtk.zip -d ~/.themes
rm -rf ~/.themes/Dracula && mv ~/.themes/gtk-master ~/.themes/Dracula
grep -rlIiE '#bd93f9|189, *147, *249' ~/.themes/Dracula | xargs -r sed -i -E 's/#bd93f9/#a3be8c/Ig; s/189, *147, *249/163, 190, 140/g'
mkdir -p ~/.config/gtk-4.0
cp -r ~/.themes/Dracula/assets ~/.config/
cp ~/.themes/Dracula/gtk-4.0/gtk.css ~/.themes/Dracula/gtk-4.0/gtk-dark.css ~/.config/gtk-4.0/
gsettings set org.gnome.desktop.interface gtk-theme "Dracula"
gsettings set org.gnome.desktop.wm.preferences theme "Dracula"
gsettings set org.gnome.desktop.interface color-scheme "prefer-dark"
