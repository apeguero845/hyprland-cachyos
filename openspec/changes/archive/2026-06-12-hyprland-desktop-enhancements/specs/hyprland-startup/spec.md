# Delta for Hyprland Startup

## MODIFIED Requirements

### Requirement: Wallpaper setter

The system MUST start swww and set the default wallpaper with a fade transition on session start.
(Previously: started hyprpaper for static wallpaper)

#### Scenario: Wallpaper applied with fade

- GIVEN Hyprland starts
- WHEN the session initializes
- THEN swww MUST be running and the default wallpaper MUST be displayed with a fade transition
