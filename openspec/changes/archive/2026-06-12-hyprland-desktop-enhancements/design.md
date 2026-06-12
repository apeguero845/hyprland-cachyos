# Design: Hyprland Desktop Enhancements

## Technical Approach

Ejecución secuencial de 4 áreas independientes, cada una con su propio scope y verificación. Sin cambios arquitectónicos profundos — solo modificaciones de configuración y reemplazo de herramientas.

## Architecture Decisions

### Decision: CPU/RAM move

**Choice**: Mover módulos `cpu` y `memory` del array `modules-right` en la bottom bar al array `modules-right` en la top bar. Actualizar selectores CSS de `#bottom` a `#top`.
**Rationale**: Cambio mínimo, cero riesgo. Waybar permite mover módulos entre slots sin tocar nada más.

### Decision: Power menu implementation

**Choice**: Custom Waybar module `custom/power` que ejecuta un script `power-menu.sh`, el cual muestra un menú Rofi con las opciones.
**Rationale**: Rofi ya se instala como reemplazo de wofi, así que reusamos el mismo para el menú. Script propio para evitar dependencias externas.

### Decision: Rofi replaces wofi

**Choice**: Reemplazar `wofi --show drun` por `rofi -show drun` en binds.lua. Crear tema Catppuccin Mocha en `configs/rofi/config.rasi`. Cambiar paquete wofi → rofi-wayland en install.sh.
**Rationale**: Rofi es más potente (drun, run, filebrowser, temas custom) y tiene mejor integración con Wayland.

### Decision: swww replaces hyprpaper

**Choice**: Cambiar startup.lua de `hl.exec_once("hyprpaper")` a `hl.exec_once("swww init")` + `hl.exec_once("swww img ... --transition-fade")`. Paquete hyprpaper → swww en install.sh.
**Rationale**: swww da transiciones animadas sin perder simplicidad. hyprpaper solo hace estático.

## Data Flow

```
Waybar top bar modules-right (new order):
  tray → pulseaudio → network → bluetooth → cpu → memory → custom/power

Waybar bottom bar modules-right (simplified):
  (empty — only center shows active window)
```

```
Hyprland startup.lua (changed):
  swww init → swww img ~/wallpapers/default.jpg --transition-fade
  (was: hyprpaper → hyprctl hyprpaper wallpaper ...)
```

```
Keybinding (changed):
  SUPER+R: rofi -show drun    (was: wofi --show drun)
  SUPER+ESC: rofi -show power-menu   (new)
```

## File Changes

| File | Action | Description |
|------|--------|-------------|
| `configs/waybar/config.jsonc` | Modify | Mover cpu/memory a top bar; +bluetooth, +custom/power |
| `configs/waybar/style.css` | Modify | Estilos #top #cpu, #top #memory, #top #bluetooth, #top #custom-power |
| `configs/waybar/scripts/power-menu.sh` | Create | Script: ejecuta rofi -show power-menu con opciones |
| `configs/hypr/binds.lua` | Modify | SUPER+R: rofi -show drun; +SUPER+ESC: power menu |
| `configs/hypr/startup.lua` | Modify | swww init + swww img en vez de hyprpaper |
| `install.sh` | Modify | wofi→rofi-wayland, hyprpaper→swww, +bluez-utils |
| `configs/rofi/config.rasi` | Create | Tema Catppuccin Mocha |
| `configs/rofi/powermenu.rasi` | Create | Tema específico para power menu |

## Testing Strategy

| Layer | What to Test | Approach |
|-------|-------------|----------|
| Syntax | Config JSON, CSS, Lua, rasi | Validar con linters antes de commit |
| Integration | install.sh —dry-run | Verificar paquetes y deploy sin ejecutar |

## Migration / Rollout

No migration required. `install.sh --dry-run` verifica antes de aplicar. Backup automático de configs previos.

## Open Questions

- None — todas las decisiones están resueltas por la exploración y specs previas.
