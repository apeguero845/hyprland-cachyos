# Hyprland Base Specification

## Purpose

Configuración base del compositor Hyprland en Lua (Hyprland 0.55+): monitores, entrada (teclado, mouse, touchpad), decoración (sombras, bordes, blur), animaciones y ajustes generales del compositor.

## Requirements

### Requirement: Monitor auto-detection and configuration

The system MUST detect available monitors and apply sensible defaults (preferred resolution, auto position, scale 1.0). The user SHOULD be able to override monitor settings.

#### Scenario: Single monitor detected

- GIVEN a system with one display connected
- WHEN Hyprland starts
- THEN the monitor MUST be configured with its preferred resolution at position 0x0

#### Scenario: Multi-monitor detected

- GIVEN a system with two or more displays connected
- WHEN Hyprland starts
- THEN all monitors MUST be configured with preferred resolutions arranged left-to-right

### Requirement: Input configuration

The system MUST configure keyboard layout, mouse sensitivity, and touchpad settings. The default keyboard layout SHOULD be `us` with no variant.

#### Scenario: Default keyboard

- GIVEN a fresh installation
- WHEN Hyprland loads the input config
- THEN the keyboard MUST use `us` layout

### Requirement: Decoration settings

The system SHOULD enable rounded corners (radius 10), subtle shadows, and active window border. Blur SHOULD be enabled for a modern look.

#### Scenario: Default decorations applied

- GIVEN a running Hyprland session
- WHEN a window opens
- THEN it MUST display with rounded corners (radius 10), shadow, and border

### Requirement: Animations

The system SHOULD have smooth window animations (open, close, move, resize) with a global animation speed of 7/10.

#### Scenario: Window opens with animation

- GIVEN a running Hyprland session
- WHEN an application is launched
- THEN the window MUST animate into view
