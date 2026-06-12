# Waybar Top Specification

## Purpose

Configuración de la barra superior de Waybar. Muestra workspaces, reloj, bandeja del sistema, estado de audio y red.

## Requirements

### Requirement: Workspace display

The system MUST show active Hyprland workspaces with visual indicators for: active workspace, occupied workspaces, and urgent windows.

#### Scenario: Workspace switching visible

- GIVEN Waybar is running
- WHEN the user switches from workspace 1 to workspace 2
- THEN workspace 2 MUST be highlighted as active and workspace 1 MUST show as occupied

### Requirement: Clock

The system MUST display current date and time in format "HH:MM DD/MM".

#### Scenario: Clock shows current time

- GIVEN Waybar is running
- WHEN observing the top bar
- THEN the current local time MUST be displayed

### Requirement: System tray

The system MUST display the system tray with network, audio, and other app indicators.

#### Scenario: Tray icons visible

- GIVEN Waybar is running with nm-applet and other tray apps
- WHEN observing the top bar right side
- THEN tray icons MUST be visible and interactive

### Requirement: PulseAudio volume

The system MUST show current audio volume percentage with a clickable module that opens pavucontrol.

#### Scenario: Audio module interaction

- GIVEN Waybar is running
- WHEN the user clicks the audio module
- THEN pavucontrol (or volume mixer) MUST launch

### Requirement: Network status

The system MUST show WiFi SSID or wired connection status.

#### Scenario: Network connected

- GIVEN Waybar is running
- WHEN the system is connected to WiFi
- THEN the SSID MUST be displayed in the top bar
