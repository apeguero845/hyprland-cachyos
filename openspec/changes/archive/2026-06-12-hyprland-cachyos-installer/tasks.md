# Tasks: Hyprland CachyOS Desktop Installer

## Review Workload Forecast

| Field | Value |
|-------|-------|
| Estimated changed lines | ~550-650 |
| 400-line budget risk | High |
| Chained PRs recommended | Yes |
| Suggested split | 3 work units → 3 PRs |
| Delivery strategy | ask-always |
| Chain strategy | pending |

Decision needed before apply: Yes
Chained PRs recommended: Yes
Chain strategy: pending
400-line budget risk: High

### Suggested Work Units

| Unit | Deliverable | Likely PR | Lines | Notes |
|------|-------------|-----------|-------|-------|
| 1 | install.sh + wallpaper | PR 1 | ~180 | Foundation: el script orquestador |
| 2 | Hyprland Lua configs | PR 2 | ~200 | Compositor: monitors, binds, startup, env |
| 3 | Waybar + Kitty + Ranger | PR 3 | ~220 | Apps: dual bars, terminal, file manager |
| 4 | Docs + polish | PR 4 | ~50 | README, comments, dry-run test |

## Phase 1: Install Script Foundation

- [x] 1.1 `install.sh` — crear script con: root check, distro detection, package list
- [x] 1.2 `install.sh` — agregar backup de configs existentes con timestamp
- [x] 1.3 `install.sh` — agregar deploy de configs por copia directa
- [x] 1.4 `install.sh` — agregar detección NVIDIA y aplicar env workarounds
- [x] 1.5 `install.sh` — agregar `--dry-run` flag
- [x] 1.6 `wallpapers/default.jpg` — agregar wallpaper default

## Phase 2: Hyprland Lua Configs

- [x] 2.1 `configs/hypr/env.conf` — environment variables (NVIDIA, cursor, etc.)
- [x] 2.2 `configs/hypr/monitors.lua` — auto-config de monitores con preferred resolution
- [x] 2.3 `configs/hypr/binds.lua` — keybindings: apps, workspaces, windows, media
- [x] 2.4 `configs/hypr/startup.lua` — autostart: waybar, hyprpaper, dunst, nm-applet, polkit
- [x] 2.5 `configs/hypr/hyprland.lua` — entry point: input, decoration, animations, require()

## Phase 3: Waybar + Kitty + Ranger

- [x] 3.1 `configs/waybar/config.jsonc` — top bar: workspaces, clock, tray, audio, network
- [x] 3.2 `configs/waybar/style.css` — top bar styles
- [x] 3.3 `configs/waybar/config.jsonc` — bottom bar: app launcher, window title, cpu/mem/network
- [x] 3.4 `configs/waybar/style.css` — bottom bar styles (CSS class `#bottom`)
- [x] 3.5 `configs/kitty/kitty.conf` — theme, font, opacity, tabs, keybindings
- [x] 3.6 `configs/ranger/rc.conf` — column view, preview, icons
- [x] 3.7 `configs/ranger/scope.sh` — preview script for images and files

## Phase 4: Polish

- [x] 4.1 `README.md` — instrucciones de instalación y uso
- [ ] 4.2 Validar Lua syntax: `luac -p` en todos los .lua
- [ ] 4.3 Validar JSON: `jq` en waybar config.jsonc
- [ ] 4.4 Validar bash: `bash -n install.sh`
- [ ] 4.5 Probar install.sh con `--dry-run` en CachyOS
