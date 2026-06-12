# Design: Hyprland CachyOS Desktop Installer

## Technical Approach

Instalador modular con dotfiles separados por componente y un script orquestador `install.sh`. Los configs se deployan por copia directa (no symlinks por defecto) con backup automático. Los configs de Hyprland usan Lua nativo (Hyprland 0.55+), no hyprlang legacy.

## Architecture Decisions

### Decision: Config deployment method

| Opción | Tradeoff | Decisión |
|--------|----------|----------|
| Symlinks (stow) | + Fácil actualizar, - El usuario modifica el repo | ❌ |
| **Copia directa** | + El usuario es libre de modificar, - Hay que re-ejecutar para actualizar | ✅ |
| Copia con symlink opt-in | + Flexible, +/- más complejo | ✅ flag `--symlink` |

**Rationale**: Para un usuario que recién empieza con Hyprland, la copia directa es más segura. No queremos que rompa su instalación por editar el repo.

### Decision: Lua config structure

| Opción | Tradeoff | Decisión |
|--------|----------|----------|
| Monolítico (un solo hyprland.lua) | + Simple, - difícil de mantener | ❌ |
| **Modular (require)** | + Organizado, + escalable, - más archivos | ✅ |

**Rationale**: Separar hyprland.lua en `monitors.lua`, `binds.lua`, `startup.lua` usando `require()`. El config principal solo orquesta.

### Decision: Dual Waybar approach

| Opción | Tradeoff | Decisión |
|--------|----------|----------|
| Una instancia + array JSON | + Simple, - no se puede reiniciar una barra sola | ✅ |
| Dos instancias (waybar -c) | + Independientes, + más control, - dos procesos | ❌ |

**Rationale**: Waybar soporta arrays en el JSON. Un solo proceso, un solo `style.css`, maneja todo. Si el usuario quiere matar solo la bottom, puede filtrar por el `name` CSS class.

## File Structure

```
hyprland-cachyos/
├── install.sh                          # Orquestador (bash)
├── configs/
│   ├── hypr/
│   │   ├── hyprland.lua                # Entry point, require() de modules
│   │   ├── monitors.lua                # hl.monitor() configs
│   │   ├── binds.lua                   # hl.bind() keybindings
│   │   ├── startup.lua                 # hl.exec_once() autostart
│   │   ├── env.conf                    # Environment variables (NVIDIA, etc.)
│   │   └── wallpapers/
│   │       └── default.jpg
│   ├── waybar/
│   │   ├── config.jsonc                # Array [top_config, bottom_config]
│   │   └── style.css                   # Styles for both bars
│   ├── kitty/
│   │   └── kitty.conf                  # Terminal config
│   └── ranger/
│       ├── rc.conf                     # Main ranger config
│       └── scope.sh                    # Preview script
├── wallpapers/
│   └── default.jpg
└── openspec/                           # SDD artifacts
```

## Data Flow

```
User runs:
  bash install.sh
       │
       ▼
┌─────────────────────────────┐
│ 1. Root/sudo check          │
│ 2. Detect distro (pacman?)  │
│ 3. Detect GPU (NVIDIA?)     │
└──────────┬──────────────────┘
           ▼
┌─────────────────────────────┐
│ 4. Install packages (pacman)│
│    - Core: hyprland, waybar │
│    - Apps: kitty, ranger    │
│    - Util: hyprpaper, dunst │
│    - Audio: pipewire        │
│    - Fonts: nerd-fonts      │
└──────────┬──────────────────┘
           ▼
┌─────────────────────────────┐
│ 5. Backup existing configs  │
│    ~/.config/hypr/          │
│    → hyprland-backup-DATE/  │
└──────────┬──────────────────┘
           ▼
┌─────────────────────────────┐
│ 6. Deploy configs           │
│    configs/* → ~/.config/*  │
│    (copia directa)          │
└──────────┬──────────────────┘
           ▼
┌─────────────────────────────┐
│ 7. Apply NVIDIA workarounds │
│    (if detected)            │
└──────────┬──────────────────┘
           ▼
┌─────────────────────────────┐
│ 8. Print summary            │
│    "Instalación completada" │
│    "Iniciá con: Hyprland"   │
└─────────────────────────────┘
```

## Lua Config Architecture

```
hyprland.lua (entry point)
  ├── require("monitors")    → hl.monitor() definitions
  ├── require("binds")       → hl.bind() and hl.keybinds()
  └── require("startup")     → hl.exec_once() for autostart apps

Inline in hyprland.lua:
  - hl.config({ input = {...} })
  - hl.config({ decoration = {...} })
  - hl.config({ animations = {...} })
  - hl.config({ windowrule = {...} })
  - hl.env() for NVIDIA workarounds
```

## Waybar Config Architecture

```
config.jsonc:
[
  {   // TOP BAR
    "layer": "top",
    "position": "top",
    "name": "top",
    "modules-left": ["hyprland/workspaces"],
    "modules-center": ["clock"],
    "modules-right": ["tray", "pulseaudio", "network"],
    ...
  },
  {   // BOTTOM BAR
    "layer": "top",
    "position": "bottom",
    "name": "bottom",
    "modules-left": ["custom/app-launcher"],
    "modules-center": ["hyprland/window"],
    "modules-right": ["cpu", "memory", "network"],
    ...
  }
]

style.css:
  #top { ... }
  #bottom { ... }
```

## File Changes

| File | Action | Description |
|------|--------|-------------|
| `install.sh` | Create | Script orquestador de instalación |
| `configs/hypr/hyprland.lua` | Create | Entry point, decoration, input, animations |
| `configs/hypr/monitors.lua` | Create | Monitor configuration |
| `configs/hypr/binds.lua` | Create | All keybindings |
| `configs/hypr/startup.lua` | Create | Autostart applications |
| `configs/hypr/env.conf` | Create | Environment variables |
| `configs/waybar/config.jsonc` | Create | Dual bar JSON config |
| `configs/waybar/style.css` | Create | Bar styling |
| `configs/kitty/kitty.conf` | Create | Terminal config |
| `configs/ranger/rc.conf` | Create | File manager config |
| `configs/ranger/scope.sh` | Create | Preview script |
| `wallpapers/default.jpg` | Create | Default wallpaper |

## Testing Strategy

| Layer | What to Test | Approach |
|-------|-------------|----------|
| Syntax | Lua configs | `luac -p` syntax check |
| Syntax | JSON config | `jq` validation |
| Syntax | Bash script | `bash -n install.sh` |
| Dry-run | Install script | `--dry-run` flag que solo muestra lo que haría |
| Manual | Full install | Probar en CachyOS VM o real |

## Migration / Rollout

No migration required. Es un proyecto nuevo desde cero.

## Open Questions

- [ ] ¿Catppuccin Mocha como tema default o uno más neutral?
- [ ] ¿Usar wofi o rofi-lbonn-wayland como app launcher?
- [ ] ¿Incluir teoría de colores con pywal/wallust o color fijo?
