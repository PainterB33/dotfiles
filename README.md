# Escritorio Hyprland

Configuración personal de un escritorio Wayland con Hyprland para Ubuntu 26.04. Combina la paleta Dracula con un acento verde salvia (`#a3be8c`) y una fuente JetBrainsMono Nerd Font.

## Componentes

- **Hyprland**: compositor, atajos de teclado y reglas de ventanas.
- **Waybar**, **Wofi** y **Mako**: barra, lanzador de aplicaciones y notificaciones.
- **Kitty**, **Zsh**, **Starship** y **Fastfetch**: terminal y entorno de shell.
- **Swaylock**: bloqueo de pantalla.
- Scripts para el menú de energía y capturas de pantalla.
- Tema GTK Dracula con el acento verde salvia.

## Requisitos

La configuración está pensada para Ubuntu 26.04 con una sesión Wayland. Instala los programas y utilidades que utiliza:

```bash
sudo apt update
sudo apt install \
  git stow curl unzip \
  hyprland waybar wofi mako-notifier libnotify-bin \
  swaybg grim slurp wl-clipboard swaylock \
  kitty zsh fastfetch starship \
  network-manager-gnome blueman nautilus \
  pavucontrol brightnessctl playerctl \
  gnome-control-center \
  xdg-desktop-portal-hyprland xdg-desktop-portal-gtk \
  zsh-autosuggestions zsh-syntax-highlighting
```

Instala también [JetBrainsMono Nerd Font](https://github.com/ryanoasis/nerd-fonts/releases) y actualiza la caché de fuentes:

```bash
mkdir -p ~/.local/share/fonts/JetBrainsMonoNerdFont
unzip JetBrainsMono.zip -d ~/.local/share/fonts/JetBrainsMonoNerdFont
fc-cache -f
```

Descarga el archivo de la fuente desde la página oficial y sustituye `JetBrainsMono.zip` por el nombre del archivo descargado.

## Instalación

1. Clona el repositorio publicado en `~/dotfiles` y entra en el directorio:

   ```bash
   cd ~/dotfiles
   ```

2. Copia los recursos visuales a las ubicaciones que utilizan las configuraciones:

   ```bash
   mkdir -p ~/Pictures/wallpapers
   cp assets/logo.png ~/Pictures/logo.png
   cp assets/wallpapers/fondo.jpg ~/Pictures/wallpapers/fondo.jpg
   ```

3. Comprueba qué enlaces crearía GNU Stow. Si hay archivos de configuración existentes, haz una copia de seguridad y resuelve los conflictos antes de continuar:

   ```bash
   stow -n -t "$HOME" hypr waybar wofi mako swaylock fastfetch kitty xdg-desktop-portal starship zsh scripts
   ```

4. Si la simulación no muestra conflictos, crea los enlaces:

   ```bash
   stow -t "$HOME" hypr waybar wofi mako swaylock fastfetch kitty xdg-desktop-portal starship zsh scripts
   ```

5. Instala el tema GTK y cambia el shell predeterminado:

   ```bash
   ./setup-theme.sh
   chsh -s "$(command -v zsh)"
   ```

6. Cierra la sesión y elige **Hyprland** en el gestor de inicio de sesión.

El script del tema descarga el tema GTK Dracula desde su repositorio oficial, lo ajusta al color de acento y aplica la configuración GTK mediante `gsettings`.

## Atajos principales

| Atajo | Acción |
| --- | --- |
| `Super` + `Q` | Abrir Kitty |
| `Super` + `E` | Abrir el gestor de archivos |
| `Super` + `R` | Abrir Wofi |
| `Super` + `L` | Bloquear la pantalla |
| `Super` + `Shift` + `E` | Abrir el menú de energía |
| `Impr Pant` | Capturar la pantalla |
| `Super` + `Shift` + `S` | Seleccionar un área para capturar |
| `Super` + `1` … `0` | Cambiar de espacio de trabajo |

Las capturas se guardan en `~/Pictures/Screenshots` y también se copian al portapapeles.

## Personalización

- Cambia el teclado (`latam`), los atajos y las reglas de ventanas en `hypr/.config/hypr/hyprland.conf`.
- Ajusta colores y módulos en los archivos de `waybar/`, `wofi/`, `mako/`, `kitty/` y `starship/`.
- Sustituye `~/Pictures/logo.png` y `~/Pictures/wallpapers/fondo.jpg` por tus propios recursos.
- Revisa los paquetes instalados si no utilizas algún componente, como Bluetooth, NetworkManager o GNOME Control Center.

## Desinstalación

Desde `~/dotfiles`, elimina los enlaces creados por Stow:

```bash
stow -D -t "$HOME" hypr waybar wofi mako swaylock fastfetch kitty xdg-desktop-portal starship zsh scripts
```

Esto no elimina los archivos originales del repositorio ni los recursos que copiaste a `~/Pictures`.
