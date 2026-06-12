# Hyprland Keybinds Specification

## Purpose

Define todos los atajos de teclado para navegación de workspaces, manejo de ventanas, lanzamiento de aplicaciones y control del sistema.

## Requirements

### Requirement: Application launchers

The system MUST define keybindings for launching: Kitty (SUPER+Q), Rofi (SUPER+R), Ranger (SUPER+E), browser (SUPER+B).

#### Scenario: Launch Kitty

- GIVEN a running Hyprland session
- WHEN the user presses SUPER+Q
- THEN Kitty MUST launch

#### Scenario: Open app launcher

- GIVEN a running Hyprland session
- WHEN the user presses SUPER+R
- THEN the app launcher (rofi -show drun) MUST open

### Requirement: Workspace navigation

The system MUST support SUPER+[1-9] to switch workspaces and SUPER+SHIFT+[1-9] to move windows between workspaces.

#### Scenario: Switch workspace

- GIVEN a running Hyprland session with multiple workspaces
- WHEN the user presses SUPER+3
- THEN the active workspace MUST switch to workspace 3

#### Scenario: Move window to workspace

- GIVEN a focused window on workspace 1
- WHEN the user presses SUPER+SHIFT+4
- THEN the window MUST move to workspace 4 and focus SHOULD stay on workspace 1

### Requirement: Window management

The system MUST support toggle floating (SUPER+F), fullscreen (SUPER+SHIFT+F), kill window (SUPER+W), and cycle layouts (SUPER+TAB).

#### Scenario: Toggle floating

- GIVEN a tiled window
- WHEN the user presses SUPER+F
- THEN the window MUST toggle to floating mode

### Requirement: Power menu keybind

The system SHOULD bind SUPER+ESC to open the power menu via rofi.

#### Scenario: Power menu via keybind

- GIVEN a running Hyprland session
- WHEN the user presses SUPER+ESC
- THEN the power menu SHOULD open with lock, logout, suspend, reboot, shutdown options

### Requirement: Media and volume control

The system SHOULD bind volume keys (XF86AudioRaiseVolume, XF86AudioLowerVolume, XF86AudioMute) to PulseAudio/PipeWire controls.

#### Scenario: Volume up

- GIVEN a running Hyprland session
- WHEN the user presses the volume up key
- THEN the system volume MUST increase
