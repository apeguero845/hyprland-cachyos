# Delta for Hyprland Keybinds

## MODIFIED Requirements

### Requirement: Application launchers

The system MUST define keybindings for launching: Kitty (SUPER+Q), App Launcher via Rofi (SUPER+R), Ranger (SUPER+E), browser (SUPER+B).
(Previously: App launcher used wofi)

#### Scenario: Open app launcher

- GIVEN a running Hyprland session
- WHEN the user presses SUPER+R
- THEN the app launcher (rofi -show drun) MUST open

#### Scenario: Launch Kitty

- GIVEN a running Hyprland session
- WHEN the user presses SUPER+Q
- THEN Kitty MUST launch

### Requirement: Power menu keybind (new)

The system SHOULD bind SUPER+ESC to open the power menu via rofi.

#### Scenario: Power menu via keybind

- GIVEN a running Hyprland session
- WHEN the user presses SUPER+ESC
- THEN the power menu SHOULD open with lock, logout, suspend, reboot, shutdown options
