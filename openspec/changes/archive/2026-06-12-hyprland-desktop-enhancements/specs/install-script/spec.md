# Delta for Install Script

## MODIFIED Requirements

### Requirement: Package installation

The script MUST install all required packages via pacman. The package list MUST include rofi-wayland and swww, and MUST replace wofi with rofi-wayland.
(Previously: included wofi and hyprpaper instead)

#### Scenario: Fresh install

- GIVEN a clean CachyOS installation
- WHEN the script runs
- THEN it MUST install rofi-wayland, swww, bluez-utils, and bluez instead of wofi and hyprpaper
- AND the script MUST NOT install wofi or hyprpaper

### Requirement: Wallpaper setup

The script MUST copy the default wallpaper to ~/.config/hypr/wallpapers/ and configure swww to load it with a fade transition.
(Previously: configured hyprpaper to load the wallpaper)

#### Scenario: Wallpaper configured via swww

- GIVEN the script completes
- WHEN Hyprland starts
- THEN the default wallpaper MUST be visible via swww with a fade transition
