# Waybar Bottom Specification

## Purpose

Configuración de la barra inferior de Waybar. Funciona como dock/app taskbar: muestra lanzador de apps, título de ventana activa, y monitoreo del sistema (CPU, RAM, disco, red).

## Requirements

### Requirement: App launcher button

The system MUST show a clickable button to open the app launcher (wofi). The button SHOULD display an icon or text "Apps".

#### Scenario: Launch app launcher from bottom bar

- GIVEN Waybar bottom bar is visible
- WHEN the user clicks the app launcher button
- THEN wofi MUST open

### Requirement: Active window title

The system MUST display the title of the currently focused window in the center of the bottom bar.

#### Scenario: Window title updates

- GIVEN multiple windows open
- WHEN the user switches focus from Firefox to Kitty
- THEN the bottom bar MUST update to show Kitty's window title

### Requirement: CPU monitor

The system MUST display current CPU usage percentage.

#### Scenario: CPU usage visible

- GIVEN Waybar bottom bar is running
- WHEN observing the right side modules
- THEN current CPU usage MUST be displayed and updating in real-time

### Requirement: Memory monitor

The system MUST display current RAM usage in GB or percentage.

#### Scenario: Memory usage visible

- GIVEN Waybar bottom bar is running
- WHEN observing the right side modules
- THEN current RAM usage MUST be displayed

### Requirement: Network speed

The system SHOULD display current upload/download speed.

#### Scenario: Network throughput visible

- GIVEN Waybar bottom bar is running with network activity
- WHEN observing the bottom bar
- THEN upload and download speeds SHOULD be displayed
