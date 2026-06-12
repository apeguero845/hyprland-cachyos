# Delta for Waybar Top

## ADDED Requirements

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

### Requirement: Power menu

The system SHOULD provide a clickable power menu in the top bar. On click, it MUST show options: Lock, Logout, Suspend, Reboot, Shutdown. The options SHOULD be rendered via Rofi.

#### Scenario: Power menu opens

- GIVEN Waybar top bar is running
- WHEN the user clicks the power menu icon
- THEN a menu MUST appear with lock, logout, suspend, reboot, and shutdown options

### Requirement: System monitors moved

The system MUST display CPU usage percentage and RAM usage percentage in the top bar (previously in bottom bar).

#### Scenario: CPU in top bar

- GIVEN Waybar top bar is running
- WHEN observing the right side modules
- THEN current CPU usage MUST be displayed in the top bar

#### Scenario: RAM in top bar

- GIVEN Waybar top bar is running
- WHEN observing the right side modules
- THEN current RAM usage MUST be displayed in the top bar
