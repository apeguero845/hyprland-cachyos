# Ranger File Manager Specification

## Purpose

Configuración de Ranger como gestor de archivos por terminal: previews, icons, column view, y keybindings esenciales.

## Requirements

### Requirement: File previews

The system MUST enable file previews for text files, images (via kitty terminal protocol), and directories.

#### Scenario: Preview text file

- GIVEN Ranger is open in Kitty
- WHEN the user navigates to a text file and moves focus to the preview pane
- THEN the file content MUST be displayed in the preview column

### Requirement: Icons

The system MUST display file type icons using devicons/nerd fonts integration.

#### Scenario: File icons visible

- GIVEN Ranger is open
- WHEN viewing a directory listing
- THEN each file MUST show an icon corresponding to its type

### Requirement: Column view

The system MUST use multi-column view (default 3 columns) showing parent directory, current directory, and preview.

#### Scenario: Three columns displayed

- GIVEN Ranger is open
- WHEN browsing a directory
- THEN three columns MUST be visible: parent dir, current dir, file preview

### Requirement: Image preview

The system SHOULD preview images directly in the Kitty terminal using the kitty image protocol.

#### Scenario: Image preview in terminal

- GIVEN Ranger is open in Kitty
- WHEN navigating to an image file
- THEN the image SHOULD be displayed as a preview in the terminal

### Requirement: Keybindings

The system MUST configure standard Ranger keybindings: quit (Q), copy (yy), paste (pp), rename (cw), mkdir (dd), delete (dD).

#### Scenario: Copy and paste file

- GIVEN Ranger is open
- WHEN the user selects a file with yy and navigates to another directory with pp
- THEN the file MUST be copied to the destination
