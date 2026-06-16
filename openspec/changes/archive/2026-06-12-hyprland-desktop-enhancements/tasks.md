# Tasks: Hyprland Desktop Enhancements

## Review Workload Forecast

| Field | Value |
|-------|-------|
| Estimated changed lines | ~140-160 |
| 400-line budget risk | Low |
| Chained PRs recommended | No |
| Suggested split | Single PR |
| Delivery strategy | ask-always |

Decision needed before apply: No
Chained PRs recommended: No
Chain strategy: size-exception
400-line budget risk: Low

## Phase 1: CPU/RAM Move

- [x] 1.1 Mover `cpu` y `memory` de bottom `modules-right` a top `modules-right` en `configs/waybar/config.jsonc`
- [x] 1.2 Mover estilos `#bottom #cpu` y `#bottom #memory` a `#top #cpu` y `#top #memory` en `configs/waybar/style.css`

## Phase 2: Waybar Improvements

- [x] 2.1 Agregar módulo `bluetooth` nativo a top bar `modules-right` en `configs/waybar/config.jsonc`
- [x] 2.2 Agregar estilos `#top #bluetooth` en `configs/waybar/style.css`
- [x] 2.3 Crear `configs/waybar/scripts/power-menu.sh` con opciones: Lock, Logout, Suspend, Reboot, Shutdown vía rofi
- [x] 2.4 Agregar módulo `custom/power` a top bar en `configs/waybar/config.jsonc`
- [x] 2.5 Agregar estilos `#top #custom-power` en `configs/waybar/style.css`

## Phase 3: Rofi Migration

- [x] 3.1 Cambiar SUPER+R de `wofi --show drun` a `rofi -show drun` en `configs/hypr/binds.lua`
- [x] 3.2 Agregar SUPER+ESC → power menu via rofi en `configs/hypr/binds.lua`
- [x] 3.3 Crear `configs/rofi/config.rasi` con tema Catppuccin Mocha
- [x] 3.4 Crear `configs/rofi/powermenu.rasi` con tema para menú de apagado
- [x] 3.5 Cambiar app launcher en bottom bar de wofi a rofi en `configs/waybar/config.jsonc`

## Phase 4: swww Wallpapers

- [x] 4.1 Cambiar `hl.exec_once("hyprpaper")` por `hl.exec_once("swww init")` + `swww img ... --transition-fade` en `configs/hypr/startup.lua`

## Phase 5: Package Updates

- [x] 5.1 En `install.sh`: cambiar wofi→rofi-wayland, hyprpaper→swww, +bluez-utils en PACKAGES_CORE
