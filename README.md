# Hyprland CachyOS Desktop

Instalador y configuración modular de Hyprland para CachyOS / Arch Linux.

Incluye Waybar (barra superior e inferior), Kitty (terminal), y Ranger (file manager) listos para usar.

## Requisitos

- CachyOS o cualquier distribución basada en Arch Linux
- `pacman` como gestor de paquetes
- Conexión a internet
- GPU compatible con Hyprland (NVIDIA requiere workarounds incluidos)

## Instalación

```bash
# Clonar el repositorio
git clone <repo-url> hyprland-cachyos
cd hyprland-cachyos

# Instalación completa
bash install.sh

# Vista previa sin cambios
bash install.sh --dry-run

# Usar symlinks en vez de copia (para actualizar fácil)
bash install.sh --symlink
```

El script:
1. Verifica permisos y detecta el sistema
2. Instala todos los paquetes necesarios
3. Hace backup de configs existentes con timestamp
4. Copia las configuraciones a `~/.config/`
5. Detecta NVIDIA y aplica workarounds
6. Configura el wallpaper default

## Uso

Iniciar Hyprland desde un TTY:

```bash
Hyprland
```

### Atajos de teclado

| Atajo | Acción |
|---|---|
| `SUPER + Q` | Abrir Kitty |
| `SUPER + R` | Lanzador de apps (wofi) |
| `SUPER + E` | Abrir Ranger |
| `SUPER + B` | Abrir navegador |
| `SUPER + 1-9` | Cambiar workspace |
| `SUPER + SHIFT + 1-9` | Mover ventana a workspace |
| `SUPER + F` | Toggle floating |
| `SUPER + SHIFT + F` | Pantalla completa |
| `SUPER + W` | Cerrar ventana |
| `SUPER + Tab` | Ciclar entre ventanas |
| `SUPER + Flechas` | Navegar entre ventanas |
| `SUPER + SHIFT + Flechas` | Mover ventana |
| `SUPER + CTRL + Flechas` | Redimensionar ventana |
| `SUPER + SHIFT + S` | Screenshot de región |
| `SUPER + P` | Screenshot de pantalla |
| `SUPER + SHIFT + R` | Recargar configuración |

### Volumen y medios

| Tecla | Acción |
|---|---|
| `XF86AudioRaiseVolume` | Subir volumen |
| `XF86AudioLowerVolume` | Bajar volumen |
| `XF86AudioMute` | Silenciar |
| `XF86MonBrightnessUp/Down` | Brillo de pantalla |

## Estructura del proyecto

```
├── install.sh              # Script de instalación
├── configs/
│   ├── hypr/
│   │   ├── hyprland.lua    # Config principal (Lua)
│   │   ├── monitors.lua    # Monitores
│   │   ├── binds.lua       # Keybindings
│   │   ├── startup.lua     # Autostart
│   │   └── env.conf        # Variables de entorno
│   ├── waybar/
│   │   ├── config.jsonc    # Barra superior e inferior
│   │   └── style.css       # Estilos Catppuccin Mocha
│   ├── kitty/
│   │   └── kitty.conf      # Terminal
│   └── ranger/
│       ├── rc.conf         # File manager
│       └── scope.sh        # Previews
└── wallpapers/
    └── default.jpg
```

## Personalización

Cada componente tiene su propio archivo de configuración en `configs/`. Modificá directamente los archivos y re-ejecutá `install.sh` para deployar, o editá los archivos ya copiados en `~/.config/`.

### Tema

Los colores siguen la paleta **Catppuccin Mocha**. Para cambiarlos:
- Waybar: editá `~/.config/waybar/style.css`
- Kitty: editá los colores en `~/.config/kitty/kitty.conf`
- Hyprland: editá `col.active_border` y `col.inactive_border` en `hyprland.lua`

## NVIDIA

Si tenés GPU NVIDIA, `install.sh` lo detecta automáticamente y agrega:
- `WLR_NO_HARDWARE_CURSORS=1`
- `LIBVA_DRIVER_NAME=nvidia`
- `__GLX_VENDOR_LIBRARY_NAME=nvidia`

## Licencia

MIT
