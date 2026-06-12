# Kitty Terminal Specification

## Purpose

Configuración del terminal Kitty: theme visual, fuente, opacidad, tamaño y keybindings básicos.

## Requirements

### Requirement: Theme and appearance

The system MUST apply a consistent color theme (Catppuccin Mocha or similar dark theme) with opacity set to 0.95.

#### Scenario: Terminal loads with theme

- GIVEN Kitty is launched
- WHEN the terminal window opens
- THEN it MUST display the configured dark theme with semi-transparent background

### Requirement: Font configuration

The system MUST use a Nerd Font (JetBrainsMono Nerd Font) at size 12 for proper icon and glyph rendering.

#### Scenario: Font renders correctly

- GIVEN Kitty is running
- WHEN displaying text with icons (e.g., in ranger or prompt)
- THEN Nerd Font glyphs MUST render properly

### Requirement: Tab bar

The system SHOULD enable tabs with a minimal style. The tab bar SHOULD be positioned at the bottom.

#### Scenario: Tabs available

- GIVEN Kitty is running
- WHEN the user opens a new tab (CTRL+SHIFT+T)
- THEN a new tab MUST appear with its title visible

### Requirement: Keybindings

The system MUST configure sensible keybindings: copy (CTRL+SHIFT+C), paste (CTRL+SHIFT+V), new tab (CTRL+SHIFT+T), close tab (CTRL+SHIFT+Q), and font size zoom (CTRL++ / CTRL+-).

#### Scenario: Copy and paste

- GIVEN Kitty is running
- WHEN the user selects text and presses CTRL+SHIFT+C
- THEN the selected text MUST be copied to the clipboard
