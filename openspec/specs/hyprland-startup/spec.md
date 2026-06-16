# Hyprland Startup Specification

## Purpose

Define qué aplicaciones y servicios se ejecutan automáticamente al iniciar la sesión de Hyprland.

## Requirements

### Requirement: Status bar autostart

The system MUST start Waybar on session start. Both top and bottom bars MUST be launched.

#### Scenario: Waybar starts with Hyprland

- GIVEN Hyprland starts
- WHEN the session initializes
- THEN Waybar MUST be running with both top and bottom bars visible

### Requirement: Wallpaper setter

The system MUST start swww and set the default wallpaper with a fade transition on session start.

#### Scenario: Wallpaper applied with fade

- GIVEN Hyprland starts
- WHEN the session initializes
- THEN swww MUST be running and the default wallpaper MUST be displayed with a fade transition

### Requirement: Notification daemon

The system MUST start dunst (or mako) for desktop notifications.

#### Scenario: Notifications available

- GIVEN Hyprland starts
- WHEN the session initializes
- THEN dunst MUST be running and ready to receive notifications

### Requirement: Network Manager applet

The system SHOULD start nm-applet for WiFi/network management via system tray.

#### Scenario: Network tray icon

- GIVEN Hyprland starts
- WHEN the session initializes
- THEN nm-applet SHOULD be running in the system tray

### Requirement: Authentication agent

The system MUST start polkit-kde-authentication-agent for graphical auth dialogs.

#### Scenario: Polkit agent running

- GIVEN Hyprland starts
- WHEN the session initializes
- THEN polkit-kde-authentication-agent MUST be running
