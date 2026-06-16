# Waybar Bottom Specification

## Purpose

Configuración de la barra inferior de Waybar. Funciona como dock/app taskbar: muestra lanzador de apps y título de ventana activa.

## Requirements

### Requirement: App launcher button

The system MUST show a clickable button to open the app launcher (rofi). The button SHOULD display an icon or text "Apps".

#### Scenario: Launch app launcher from bottom bar

- GIVEN Waybar bottom bar is visible
- WHEN the user clicks the app launcher button
- THEN rofi MUST open

### Requirement: Active window title

The system MUST display the title of the currently focused window in the center of the bottom bar.

#### Scenario: Window title updates

- GIVEN multiple windows open
- WHEN the user switches focus from Firefox to Kitty
- THEN the bottom bar MUST update to show Kitty's window title


