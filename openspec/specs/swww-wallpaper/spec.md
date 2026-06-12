# swww Wallpaper Specification

## Purpose

Gestión de fondos de pantalla animados usando swww como reemplazo de hyprpaper. Proporciona transiciones suaves entre wallpapers.

## Requirements

### Requirement: Wallpaper daemon

The system MUST start `swww init` on Hyprland session start. The daemon MUST manage a wallpaper image displayed as the desktop background.

#### Scenario: swww starts

- GIVEN Hyprland starts
- WHEN the session initializes
- THEN swww MUST be running as the wallpaper daemon

### Requirement: Fade transition

The system MUST apply the default wallpaper with a fade transition on session start. The transition SHOULD use swww's built-in `--transition-fade` option.

#### Scenario: Fade on startup

- GIVEN swww is initialized
- WHEN the default wallpaper is set
- THEN the wallpaper MUST appear with a smooth fade transition

### Requirement: Wallpaper image

The system MUST set `~/.config/hypr/wallpapers/default.jpg` as the wallpaper image.

#### Scenario: Wallpaper displayed

- GIVEN the script has deployed wallpapers
- WHEN swww sets the wallpaper
- THEN the default.jpg image MUST be visible as the desktop background

### Requirement: Transition options

The system MAY support additional transition types: wipe, wave, grow, outer, center, any. The default MUST be fade.

#### Scenario: Transition type change

- GIVEN swww is running with the default wallpaper
- WHEN the user manually runs `swww img` with a different transition
- THEN the chosen transition type MUST be used
