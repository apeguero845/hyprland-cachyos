# Install Script Specification

## Purpose

Script orquestador que automatiza la instalación completa: detecta el sistema, instala paquetes, deploya configs y configura el entorno.

## Requirements

### Requirement: Package installation

The script MUST install all required packages via pacman. It MUST detect whether a package is already installed and skip it. On failure, it MUST report which package failed and continue with the next.

#### Scenario: Fresh install

- GIVEN a clean CachyOS installation
- WHEN the script runs
- THEN it MUST install hyprland, waybar, kitty, ranger, rofi-wayland, swww, hyprlock, hypridle, bluez, bluez-utils, dunst, pipewire, pipewire-pulse, wireplumber, polkit-kde-agent, and nerd-fonts

#### Scenario: Package already installed

- GIVEN a system where hyprland is already installed
- WHEN the script runs
- THEN it MUST detect hyprland is present and skip its installation

### Requirement: Backup existing configs

The script MUST create a timestamped backup of any existing config directories before deploying. Backup path: `~/.config/hyprland-backup-{YYYYMMDD-HHMMSS}/`.

#### Scenario: Backup created

- GIVEN a system with existing ~/.config/hypr/
- WHEN the script runs
- THEN ~/.config MUST contain a backup directory with the previous hypr configs

### Requirement: Config deployment

The script MUST copy/symlink all configs from the repository to ~/.config/. The user MUST be able to choose between symlinks and direct copies.

#### Scenario: Configs deployed

- GIVEN all packages are installed
- WHEN the script reaches the config deployment step
- THEN all config files MUST be placed in their correct ~/.config/ locations

### Requirement: NVIDIA detection

The script MUST detect NVIDIA GPU and apply required environment variables. Detection via `lspci | grep -i nvidia`.

#### Scenario: NVIDIA detected

- GIVEN a system with NVIDIA GPU
- WHEN the script detects it
- THEN it MUST add `env = WLR_NO_HARDWARE_CURSORS,1` and `env = LIBVA_DRIVER_NAME,nvidia` to the Hyprland config

### Requirement: Wallpaper setup

The script MUST copy the default wallpaper to ~/.config/hypr/wallpapers/ and configure swww to load it with a fade transition.

#### Scenario: Wallpaper configured via swww

- GIVEN the script completes
- WHEN Hyprland starts
- THEN the default wallpaper MUST be visible via swww with a fade transition

### Requirement: Success summary

The script MUST print a summary of what was installed, backed up, and configured at the end.

#### Scenario: Installation complete

- GIVEN the script finishes
- THEN it MUST print: installed packages count, backed up directories, and a next-steps message
