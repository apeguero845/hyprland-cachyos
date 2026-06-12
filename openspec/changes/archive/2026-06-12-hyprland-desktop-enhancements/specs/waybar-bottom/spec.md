# Delta for Waybar Bottom

## MODIFIED Requirements

### Requirement: App launcher button

The system MUST show a clickable button to open the app launcher (rofi). The button SHOULD display an icon or text "Apps".
(Previously: app launcher opened wofi)

#### Scenario: Launch app launcher from bottom bar

- GIVEN Waybar bottom bar is running
- WHEN the user clicks the app launcher button
- THEN rofi MUST open instead of wofi

### Requirement: Active window title

The system MUST display the title of the currently focused window in the center of the bottom bar.

#### Scenario: Window title updates

- GIVEN multiple windows open
- WHEN the user switches focus from Firefox to Kitty
- THEN the bottom bar MUST update to show Kitty's window title

## REMOVED Requirements

### Requirement: CPU monitor

(Reason: CPU monitor moved to Waybar top bar, spec in waybar-top delta)

### Requirement: Memory monitor

(Reason: Memory monitor moved to Waybar top bar, spec in waybar-top delta)

### Requirement: Network speed

(Reason: No longer displayed in waybar. May be re-added in a future change via custom module.)
