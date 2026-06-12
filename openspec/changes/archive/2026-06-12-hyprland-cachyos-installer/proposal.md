# Proposal: Hyprland CachyOS Desktop Installer

## Intent

Crear un instalador modular de Hyprland para CachyOS (Arch-based) que configure un escritorio funcional con barra superior e inferior (Waybar), terminal Kitty, y file manager Ranger. El usuario instala CachyOS limpio, ejecuta el script, y tiene el escritorio listo.

## Scope

### In Scope
- Script `install.sh` orquestador (detecta sistema, instala paquetes, deploya configs)
- Config de Hyprland en Lua (monitores, keybinds, rules, animations, startup)
- Waybar dual: barra superior (workspaces, clock, tray) + barra inferior (app launcher, window, sysmon)
- Config de Kitty (theme, font, keybindings básicos)
- Config de Ranger (preview, icons, basic rc.conf)
- Wallpaper default + hyprpaper config
- Backup automático de configs existentes antes de sobrescribir
- Detección NVIDIA + workarounds

### Out of Scope
- Theme switcher / múltiples temas (futuro)
- Widgets custom / EWW / AGS
- GUI settings app
- Multi-user support
- Reemplazar KDE/GNOME — convive con el DE existente

## Capabilities

### New Capabilities
- `hyprland-base`: Config principal del compositor (monitores, input, decoration, animations)
- `hyprland-keybinds`: Atajos de teclado (apps, workspace nav, window management)
- `hyprland-startup`: Apps que arrancan con la sesión
- `waybar-top`: Barra superior (workspaces, clock, system tray, pulseaudio)
- `waybar-bottom`: Barra inferior (app launcher, ventana activa, cpu/mem/network)
- `kitty-terminal`: Terminal config (theme, font, opacity, keybindings)
- `ranger-filemanager`: File manager config (previews, icons, column view)
- `install-script`: Script de instalación automatizada

### Modified Capabilities
None (proyecto nuevo, no hay specs previas)

## Approach

Estructura modular (Opción B de la exploración):

```
hyprland-cachyos/
├── install.sh              # Orquestador: detecta, instala, deploya
├── configs/
│   ├── hypr/
│   │   ├── hyprland.lua    # Config principal
│   │   ├── monitors.lua    # Monitores
│   │   ├── binds.lua       # Keybindings
│   │   └── startup.lua     # Autostart
│   ├── waybar/
│   │   ├── config.jsonc    # Top + bottom bars
│   │   └── style.css       # Estilos
│   ├── kitty/
│   │   └── kitty.conf
│   └── ranger/
│       └── rc.conf
└── wallpapers/
    └── default.jpg
```

`install.sh` usa `pacman -S` para paquetes, crea ~/.config si no existe, hace backup de configs previas, y deploya con symlinks o copia.

## Affected Areas

| Area | Impact | Description |
|------|--------|-------------|
| `install.sh` | New | Script orquestador de instalación |
| `configs/hypr/hyprland.lua` | New | Config principal del compositor |
| `configs/hypr/monitors.lua` | New | Config de monitores |
| `configs/hypr/binds.lua` | New | Keybindings |
| `configs/hypr/startup.lua` | New | Autostart apps |
| `configs/waybar/config.jsonc` | New | Config dual bar (top + bottom) |
| `configs/waybar/style.css` | New | Estilos de la barra |
| `configs/kitty/kitty.conf` | New | Terminal config |
| `configs/ranger/rc.conf` | New | File manager config |
| `wallpapers/default.jpg` | New | Wallpaper default |

## Risks

| Risk | Likelihood | Mitigation |
|------|------------|------------|
| Hyprland 0.55 Lua API cambia | Med | Probar en CachyOS real antes de release |
| NVIDIA requiere flags especiales | Med | Detectar GPU en install.sh y aplicar envs |
| CachyOS usa fish shell (no bash) | Baja | Usar `#!/bin/bash` explícito en scripts |
| Usuario ya tiene configs en ~/.config | Alta | Backup automático con timestamp |

## Rollback Plan

`install.sh` genera backup en `~/.config/hyprland-backup-{timestamp}/`. Para revertir: restaurar backups manualmente y desinstalar paquetes con `pacman -Rns`.

## Dependencies

- CachyOS instalado (o cualquier Arch-based con pacman)
- Conexión a internet
- Hyprland 0.55+ (viene en repos de CachyOS)

## Success Criteria

- [ ] `install.sh` se ejecuta sin errores en CachyOS limpio
- [ ] Hyprland inicia con `Hyprland` desde un TTY
- [ ] Waybar muestra top y bottom bars funcionales
- [ ] Kitty abre con el theme configurado
- [ ] Ranger navega con previews habilitados
- [ ] Backup se crea correctamente si hay configs previas
- [ ] NVIDIA detectado → envs aplicados
