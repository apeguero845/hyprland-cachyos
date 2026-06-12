# Rofi App Launcher Specification

## Purpose

Configuración de Rofi como reemplazo de wofi: lanzador de aplicaciones, ejecutor de comandos y menú de apagado con tema Catppuccin Mocha.

## Requirements

### Requirement: Application launcher

The system MUST use rofi-wayland as the default application launcher. Running `rofi -show drun` MUST display installed applications in a searchable grid.

#### Scenario: Rofi opens apps

- GIVEN the user presses SUPER+R
- WHEN rofi launches
- THEN it MUST display installed applications in a searchable list

#### Scenario: Launch selected app

- GIVEN rofi is open showing applications
- WHEN the user selects an app and presses Enter
- THEN the selected application MUST launch and rofi MUST close

### Requirement: Catppuccin Mocha theme

Rofi MUST use a Catppuccin Mocha color theme matching the rest of the desktop. The theme MUST use base (#1e1e2e) as background and text (#cdd6f4) as foreground.

#### Scenario: Theme applied

- GIVEN rofi is launched
- WHEN the user observes the interface
- THEN colors MUST match the Catppuccin Mocha palette

### Requirement: Power menu

The system MUST provide a rofi-based power menu with options: Lock, Logout, Suspend, Reboot, Shutdown. The menu SHALL be invocable via Waybar power module and via SUPER+ESC keybind.

#### Scenario: Power menu visible

- GIVEN the user opens the power menu
- THEN the menu MUST show: Lock, Logout, Suspend, Reboot, Shutdown

#### Scenario: Shutdown selected

- GIVEN the power menu is open
- WHEN the user selects Shutdown
- THEN the system MUST shut down
