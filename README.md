# Mis dotfiles

Hyprland + Waybar + kitty + zsh/Starship con la paleta Dracula y acento verde salvia (#a3be8c), en Ubuntu 26.04.

## Restaurar en un equipo nuevo

1. Instalar paquetes:

       sudo apt install hyprland wofi waybar mako-notifier libnotify-bin swaybg grim slurp wl-clipboard swaylock kitty zsh fastfetch starship stow git network-manager-gnome blueman pavucontrol brightnessctl xdg-desktop-portal-gtk zsh-autosuggestions zsh-syntax-highlighting

2. Instalar la fuente JetBrainsMono Nerd Font (https://github.com/ryanoasis/nerd-fonts/releases) en ~/.local/share/fonts y ejecutar `fc-cache -fv`.
3. Clonar este repositorio en ~/dotfiles y enlazar cada paquete:

       cd ~/dotfiles
       stow -t ~ hypr waybar wofi mako swaylock fastfetch kitty xdg-desktop-portal starship zsh scripts

4. Copiar `assets/logo.png` a ~/Pictures/ y `assets/wallpapers` a ~/Pictures/wallpapers/.
5. Ejecutar `./setup-theme.sh` para el tema GTK.
6. `chsh -s $(which zsh)` y volver a iniciar sesión.
