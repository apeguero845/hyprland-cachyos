# Proposal: Hyprland Desktop Enhancements

## Intent

Mejorar el escritorio Hyprland con: (1) CPU/RAM en barra superior, no en el dock, (2) módulos útiles en Waybar (bluetooth, menú de apagado), (3) Rofi reemplazando wofi con temas Catppuccin, (4) fondos animados con swww.

## Scope

### In Scope
- Mover cpu/memory de bottom bar a top bar + CSS
- Agregar bluetooth module y custom power menu a Waybar
- Mejorar tooltip del clock con calendario
- Reemplazar wofi por rofi-wayland con tema Catppuccin Mocha
- Reemplazar hyprpaper por swww con transiciones
- Actualizar install.sh con nuevos paquetes
- Script `power-menu.sh` para el menú de apagado

### Out of Scope
- Video wallpapers (mpvpaper) — futuro
- Módulos de disco/temperatura en Waybar — futuro
- Temas adicionales de Rofi — solo Catppuccin Mocha
- Migración a otro gestor de wallpapers que no sea swww

## Capabilities

### New Capabilities
- `rofi-app-launcher`: Reemplazo de wofi por rofi-wayland con tema Catppuccin Mocha y power menu
- `swww-wallpaper`: Gestión de fondos de pantalla animados con transiciones

### Modified Capabilities
- `waybar-top`: Nuevos módulos bluetooth y power menu; cpu/memory agregados desde bottom
- `waybar-bottom`: Sacar cpu/memory, queda solo como dock de apps activas
- `hyprland-keybinds`: SUPER+R cambia de wofi a rofi
- `hyprland-startup`: hyprpaper reemplazado por swww init
- `install-script`: Paquetes: wofi→rofi-wayland, +swww, +bluez-utils, +rofi-calc

## Approach

Ejecución secuencial de 4 áreas independientes: (1) CPU/RAM move, (2) Waybar mods, (3) Rofi, (4) swww. Cada una con su propio scope verificable.

## Affected Areas

| Area | Impact | Description |
|------|--------|-------------|
| `configs/waybar/config.jsonc` | Modified | Mover cpu/memory, agregar bluetooth, custom/power |
| `configs/waybar/style.css` | Modified | Estilos para nuevos módulos |
| `configs/waybar/scripts/power-menu.sh` | New | Script para menú de apagado |
| `configs/hypr/binds.lua` | Modified | SUPER+R: wofi → rofi |
| `configs/hypr/startup.lua` | Modified | hyprpaper → swww |
| `install.sh` | Modified | Paquetes actualizados |
| `configs/rofi/config.rasi` | New | Tema Catppuccin Mocha |
| `configs/rofi/powermenu.rasi` | New | Tema para power menu |

## Risks

| Risk | Likelihood | Mitigation |
|------|------------|------------|
| Bluetooth module vacío sin bluez | Media | Documentar prerequisito; install.sh incluye bluez-utils |
| swww no disponible en CachyOS | Baja | Verificar en extra repo; fallback a hyprpaper |
| Rofi-wayland rompe keybind existente | Baja | Test: SUPER+R debe seguir abriendo lanzador |

## Rollback Plan

Por área independiente: revertir commits del área específica. Si algo falla en producción, ejecutar `install.sh` de nuevo (backup automático de configs previos).

## Dependencies

- `rofi-wayland` (extra repo, CachyOS/Arch)
- `swww` (extra repo)
- `bluez` + `bluez-utils` (extra repo)

## Success Criteria

- [ ] CPU/RAM visibles en barra superior, ausentes en barra inferior
- [ ] Bluetooth muestra estado y dispositivos conectados
- [ ] Power menu permite apagar/reiniciar/suspender/cerrar sesión
- [ ] SUPER+R abre Rofi con tema Catppuccin Mocha
- [ ] Wallpaper tiene transición suave al iniciar sesión
