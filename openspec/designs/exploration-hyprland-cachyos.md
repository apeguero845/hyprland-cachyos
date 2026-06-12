# Exploration: Hyprland CachyOS Desktop Installer

## Current State

Proyecto vacío. No existe ningún archivo de configuración, script o estructura. CachyOS es una distro basada en Arch Linux con optimizaciones de rendimiento (compilador BORE/LTO, kernels optimizados). Usa `pacman` como gestor de paquetes y `fish` como shell por defecto.

## Investigación Clave

### Hyprland 0.55 — Lua Config (MAYO 2026)

**CRÍTICO**: Hyprland 0.55 reemplazó el formato hyprlang (`.conf`) por Lua (`.lua`). El formato viejo sigue funcionando 1-2 releases más pero está deprecado. Nuestro proyecto DEBE soportar Lua desde el vamos.

Antes (hyprlang, deprecado):
```
monitor = DP-1, 2560x1440@144, 0x0, 1
exec-once = waybar
bind = SUPER, Q, exec, kitty
```

Ahora (Lua):
```lua
hl.monitor({ output = "DP-1", mode = "2560x1440@144", position = "0x0", scale = 1 })
hl.exec_once("waybar")
hl.bind({ mod = "SUPER", key = "Q", exec = "kitty" })
```

Existe `hypr-migrate` para convertir configs viejos a Lua.

### Waybar — Dual Bars (Top + Bottom)

Waybar soporta múltiples instancias en un mismo archivo de configuración. Se define un **array JSON** con dos objetos, cada uno con su `position`:

```json
[
  {
    "layer": "top",
    "position": "top",
    "modules-left": ["hyprland/workspaces"],
    "modules-center": ["clock"],
    "modules-right": ["tray", "pulseaudio"]
  },
  {
    "layer": "top",
    "position": "bottom",
    "modules-left": ["custom/app-launcher"],
    "modules-center": ["hyprland/window"],
    "modules-right": ["cpu", "memory", "network"]
  }
]
```

- Se puede usar el mismo archivo ejecutando `waybar` una sola vez
- O dos instancias separadas con `-c` para distintos configs
- Se puede usar el campo `"name"` como clase CSS para estilos diferenciados

### Estructura de Archivos del Proyecto

Basado en dotfiles populares (ML4W, JaKooLit, Chibionos):

```
~/.config/
├── hypr/
│   ├── hyprland.lua          # Config principal
│   ├── monitors.lua          # Monitores
│   ├── binds.lua             # Keybindings
│   ├── startup.lua           # Apps de inicio
│   └── theme.lua             # Colores/tema
├── waybar/
│   ├── config.jsonc          # Layout y módulos (top + bottom)
│   └── style.css             # Estilos CSS
├── kitty/
│   └── kitty.conf            # Terminal config
├── ranger/
│   └── rc.conf               # File manager config
└── wallpapers/
    └── (imágenes)
```

## Enfoques

### Opción A: Script monolítico con configs embebidos

Un solo `install.sh` que contiene todo: instala paquetes, crea directorios, escribe configs inline.

| Pros | Cons |
|------|------|
| Un solo archivo para todo | Difícil de mantener/actualizar |
| Fácil de compartir | No se puede actualizar configs individuales |
| Ideal para una instalación rápida | Rompe si el usuario ya tiene configs |

### Opción B: Modular — Script + Dotfiles separados (RECOMENDADO)

Estructura separada:
- `install.sh` — orquestador: instala paquetes, crea symlinks, ejecuta config
- `dotfiles/` — carpeta con todos los configs organizados
- `configs/hypr/`, `configs/waybar/`, etc. — archivos individuales
- `setup.sh` por componente si es necesario

| Pros | Cons |
|------|------|
| Fácil de mantener y actualizar individualmente | Más archivos |
| El usuario puede modificar solo lo que quiere | Requiere entender la estructura |
| Sigue el patrón de dotfiles estándar | |
| Se puede versionar con git fácilmente | |

### Recomendación

**Opción B — Modular**. Es el estándar de la comunidad (ML4W, JaKooLit, todos lo usan así). Permite:
- Actualizar Waybar sin tocar Hyprland
- Que el usuario haga fork y modifique components individuales
- Usar symlinks con `stow` o script propio

## Paquetes a Instalar (CachyOS/Arch)

### Core
- `hyprland` — el compositor
- `waybar` — barras superior e inferior
- `kitty` — terminal
- `ranger` — file manager (terminal)
- `wofi` — app launcher (o `rofi-lbonn-wayland`)

### Utilidades
- `hyprpaper` — wallpaper
- `hyprlock` — pantalla de bloqueo
- `hypridle` — idle/inactividad
- `dunst` — notificaciones
- `polkit-kde-agent` — autenticación gráfica
- `xdg-desktop-portal-hyprland` — integración de portales

### Audio
- `pipewire`, `pipewire-pulse`, `wireplumber`

### Red
- `networkmanager` (ya viene en CachyOS)
- `network-manager-applet` — tray icon

### Fonts / Icons
- `nerd-fonts` (o fuentes específicas: `ttf-jetbrains-mono-nerd`, `ttf-font-awesome`)
- `papirus-icon-theme`

### Extras
- `thunar` — file manager GUI (opcional, complementa a Ranger)
- `btop` — monitor de sistema
- `fastfetch` — info del sistema

## Riesgos

1. **Hyprland 0.55 Lua migration**: Los configs en Lua son nuevos, puede haber cambios en la API. Monitorear el upstream.
2. **NVIDIA**: CachyOS corre en cualquier hardware. Si el usuario tiene GPU NVIDIA, se necesitan configs especiales (`env = WLR_NO_HARDWARE_CURSORS,1`, etc.)
3. **CachyOS fish shell**: El instalador debe considerar que el shell default es fish, no bash.
4. **Múltiples monitores**: La detección automática de monitores es compleja. Mejor usar `hyprctl monitors` y generar config dinámico, o dejar template con placeholders.
5. **Backup de configs existentes**: El instalador debe hacer backup antes de sobrescribir.
6. **Versiones de paquetes**: CachyOS puede tener versiones más nuevas de Hyprland que Arch vanilla.

## Ready for Proposal

Sí. Tenemos suficiente información para armar la propuesta formal.

## Próximos Pasos Sugeridos

1. `/sdd-new` con nombre `hyprland-cachyos-installer`
   - Proposal: definir alcance exacto (qué incluye, qué no)
   - Specs: detallar cada componente
   - Design: arquitectura del instalador y configs
   - Tasks: dividir en tareas implementables
