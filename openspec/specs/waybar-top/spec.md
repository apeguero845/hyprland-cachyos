# Waybar Top Specification

## Purpose

Configuración de la barra superior de Waybar. Muestra workspaces, reloj, bandeja del sistema, estado de audio, red, bluetooth, monitoreo del sistema (CPU, RAM) y menú de apagado.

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

### Requirement: Bluetooth status

The system MUST display Bluetooth adapter status (on/off) and connected device count. The module MUST show an icon reflecting connection state.

#### Scenario: Bluetooth visible

- GIVEN Waybar top bar is running
- WHEN the system has Bluetooth hardware
- THEN the Bluetooth state MUST be displayed in the top bar

#### Scenario: Bluetooth disconnected

- GIVEN Bluetooth is enabled but no devices are connected
- WHEN observing the Bluetooth module
- THEN the icon MUST show the "disconnected" state

### Requirement: CPU monitor

The system MUST display current CPU usage percentage in the top bar.

#### Scenario: CPU usage visible

- GIVEN Waybar top bar is running
- WHEN observing the right side modules
- THEN current CPU usage MUST be displayed and updating in real-time

### Requirement: Memory monitor

The system MUST display current RAM usage in percentage in the top bar.

#### Scenario: Memory usage visible

- GIVEN Waybar top bar is running
- WHEN observing the right side modules
- THEN current RAM usage MUST be displayed

### Requirement: Power menu

The system SHOULD provide a clickable power menu in the top bar. On click, it MUST show options: Lock, Logout, Suspend, Reboot, Shutdown. The options SHOULD be rendered via Rofi.

#### Scenario: Power menu opens

- GIVEN Waybar top bar is running
- WHEN the user clicks the power menu icon
- THEN a menu MUST appear with lock, logout, suspend, reboot, and shutdown options
