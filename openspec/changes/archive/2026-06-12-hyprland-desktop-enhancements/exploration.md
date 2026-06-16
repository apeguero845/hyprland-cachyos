# Exploration: Hyprland Desktop Enhancements

## Current State

### Waybar Layout
- **Top bar**: workspaces | clock | tray, pulseaudio, network
- **Bottom bar** (Mac-style dock): app-launcher (wofi) | active window | **cpu, memory**

CPU/RAM actualmente están en la barra inferior que funciona como dock de aplicaciones activas. El usuario quiere que estén en la barra superior.

### Wallpaper
- Estático vía `hyprpaper` + `hyprctl hyprpaper`
- Config en `startup.lua`: `hl.exec_once("hyprpaper")`

### App Launcher
- `wofi --show drun` atado a `SUPER+R` en `binds.lua`
- También usado en `custom/app-launcher` en Waybar bottom bar

### Packages (install.sh)
- Core: hyprland, waybar, kitty, ranger, wofi, hyprpaper, hyprlock, hypridle
- Audio: pipewire, pipewire-pulse, wireplumber
- Fuentes: ttf-jetbrains-mono-nerd, ttf-font-awesome, noto-fonts-emoji

## Affected Areas

- `configs/waybar/config.jsonc` — Layout de módulos (mover cpu/memory, agregar bluetooth, etc.)
- `configs/waybar/style.css` — Estilos para #top y #bottom
- `configs/waybar/scripts/power-menu.sh` — (nuevo) Script para menú de apagado
- `configs/hypr/binds.lua` — Cambiar wofi → rofi
- `configs/hypr/startup.lua` — Cambiar hyprpaper → swww
- `install.sh` — Paquetes: wofi→rofi-wayland, +swww, +bluez-utils, +rofi-power-menu
- `configs/rofi/config.rasi` — (nuevo) Tema Catppuccin Mocha
- `configs/hypr/hyprpaper.conf` — (opcional) Reemplazar por swww

## Approaches

### 1. CPU/RAM Move (simplest — no-brainer)
Mover módulos `cpu` y `memory` de bottom `modules-right` a top `modules-right`.
Actualizar CSS: `#bottom #cpu` → `#top #cpu`, `#bottom #memory` → `#top #memory`.
- **Esfuerzo**: Bajo (~5 min)

### 2. Waybar Improvements
| Feature | Módulo | Estado |
|---------|--------|--------|
| Bluetooth | `bluetooth` nativo | + agregar a top bar |
| Power menu | `custom/power` + script .sh | + crear script |
| Calendar | tooltip del clock | + mejorar format |
| System monitors | cpu/memory (ya se mueven) | Ya cubierto |

- **Esfuerzo**: Medio (~30 min)

### 3. Rofi Migration (reemplaza wofi)
**Opción A — Rofi básico**: Solo cambiar wofi → rofi-wayland, `rofi -show drun`
- Pros: Mínimo cambio, rofi-wayland disponible en CachyOS
- Cons: Sin tema, misma funcionalidad que wofi
- Esfuerzo: Bajo

**Opción B — Rofi con tema y power menu**: Rofi con Catppuccin Mocha theme + menú de apagado
- Pros: Look unificado, power menu reusable, filebrowser integrado
- Cons: Más archivos (tema .rasi, script power menu)
- Esfuerzo: Medio

**Recomendación**: Opción B

### 4. Animated Wallpapers (swww)
**Opción A — swww reemplaza hyprpaper**: Desinstalar hyprpaper, swww init + swww img
- Pros: Transiciones suaves (fade, wipe, grow), más moderno
- Cons: Pierde hyprpaper si se necesita después
- Esfuerzo: Bajo

**Opción B — swww coexiste**: Ambos instalados, startup usa swww con fallback a hyprpaper
- Pros: Flexible, migración gradual
- Cons: Paquete extra innecesario
- Esfuerzo: Bajo

**Recomendación**: Opción A — swww reemplaza hyprpaper completamente

## Recommendation

Orden de implementación:
1. **CPU/RAM → top bar** (cambio mínimo, desbloquea el layout correcto)
2. **Waybar mods** (bluetooth, power menu, calendar)
3. **Rofi** (tema + power menu integrado + keybind)
4. **swww** (wallpapers animados, último porque es independiente)

## Risks

- **Rofi**: `rofi-wayland` debe estar disponible en los repos de CachyOS (sí, está en `extra`)
- **swww**: Dependencia de `gs` (ghostscript) para algunas funciones — verificar si está en CachyOS
- **Bluetooth**: `bluetooth` module requiere `bluez` + `bluez-utils` corriendo — si no hay servicio, el módulo aparece vacío
- Ningún cambio rompe configs existentes porque todos son aditivos o reemplazos directos (con backup via install.sh)

## Ready for Proposal
Yes — la exploración está completa. Pasamos a propuesta.
