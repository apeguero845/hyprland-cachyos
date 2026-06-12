-- Keybindings
-- SUPER = Windows/Command key

local super = "SUPER"
local shift = "SHIFT"
local ctrl = "CTRL"
local alt = "ALT"

-- ── Application Launchers ──────────────────────────────────────────────────
hl.bind({ mod = super,       key = "Q",     exec = "kitty" })
hl.bind({ mod = super,       key = "R",     exec = "rofi -show drun" })
hl.bind({ mod = super,       key = "E",     exec = "kitty ranger" })
hl.bind({ mod = super,       key = "B",     exec = "firefox" })

-- ── Workspace Navigation ───────────────────────────────────────────────────
hl.bind({ mod = super,       key = "1",     exec = "hyprctl dispatch workspace 1" })
hl.bind({ mod = super,       key = "2",     exec = "hyprctl dispatch workspace 2" })
hl.bind({ mod = super,       key = "3",     exec = "hyprctl dispatch workspace 3" })
hl.bind({ mod = super,       key = "4",     exec = "hyprctl dispatch workspace 4" })
hl.bind({ mod = super,       key = "5",     exec = "hyprctl dispatch workspace 5" })
hl.bind({ mod = super,       key = "6",     exec = "hyprctl dispatch workspace 6" })
hl.bind({ mod = super,       key = "7",     exec = "hyprctl dispatch workspace 7" })
hl.bind({ mod = super,       key = "8",     exec = "hyprctl dispatch workspace 8" })
hl.bind({ mod = super,       key = "9",     exec = "hyprctl dispatch workspace 9" })

-- Move windows between workspaces
hl.bind({ mod = super .. "+" .. shift, key = "1", exec = "hyprctl dispatch movetoworkspace 1" })
hl.bind({ mod = super .. "+" .. shift, key = "2", exec = "hyprctl dispatch movetoworkspace 2" })
hl.bind({ mod = super .. "+" .. shift, key = "3", exec = "hyprctl dispatch movetoworkspace 3" })
hl.bind({ mod = super .. "+" .. shift, key = "4", exec = "hyprctl dispatch movetoworkspace 4" })
hl.bind({ mod = super .. "+" .. shift, key = "5", exec = "hyprctl dispatch movetoworkspace 5" })
hl.bind({ mod = super .. "+" .. shift, key = "6", exec = "hyprctl dispatch movetoworkspace 6" })
hl.bind({ mod = super .. "+" .. shift, key = "7", exec = "hyprctl dispatch movetoworkspace 7" })
hl.bind({ mod = super .. "+" .. shift, key = "8", exec = "hyprctl dispatch movetoworkspace 8" })
hl.bind({ mod = super .. "+" .. shift, key = "9", exec = "hyprctl dispatch movetoworkspace 9" })

-- Scroll through workspaces
hl.bind({ mod = super,       key = "mouse_up",   exec = "hyprctl dispatch workspace e+1" })
hl.bind({ mod = super,       key = "mouse_down", exec = "hyprctl dispatch workspace e-1" })

-- ── Window Management ──────────────────────────────────────────────────────
hl.bind({ mod = super,       key = "F",     exec = "hyprctl dispatch togglefloating" })
hl.bind({ mod = super .. "+" .. shift, key = "F", exec = "hyprctl dispatch fullscreen" })
hl.bind({ mod = super,       key = "W",     exec = "hyprctl dispatch killactive" })
hl.bind({ mod = super,       key = "T",     exec = "hyprctl dispatch togglesplit" })
hl.bind({ mod = super,       key = "Tab",  exec = "hyprctl dispatch cyclenext" })

-- Move focus
hl.bind({ mod = super,       key = "left",  exec = "hyprctl dispatch movefocus l" })
hl.bind({ mod = super,       key = "right", exec = "hyprctl dispatch movefocus r" })
hl.bind({ mod = super,       key = "up",    exec = "hyprctl dispatch movefocus u" })
hl.bind({ mod = super,       key = "down",  exec = "hyprctl dispatch movefocus d" })

-- Move windows
hl.bind({ mod = super .. "+" .. shift, key = "left",  exec = "hyprctl dispatch movewindow l" })
hl.bind({ mod = super .. "+" .. shift, key = "right", exec = "hyprctl dispatch movewindow r" })
hl.bind({ mod = super .. "+" .. shift, key = "up",    exec = "hyprctl dispatch movewindow u" })
hl.bind({ mod = super .. "+" .. shift, key = "down",  exec = "hyprctl dispatch movewindow d" })

-- Resize windows (SUPER+CTRL+arrows)
hl.bind({ mod = super .. "+" .. ctrl, key = "left",  exec = "hyprctl dispatch resizeactive -50 0" })
hl.bind({ mod = super .. "+" .. ctrl, key = "right", exec = "hyprctl dispatch resizeactive 50 0" })
hl.bind({ mod = super .. "+" .. ctrl, key = "up",    exec = "hyprctl dispatch resizeactive 0 -50" })
hl.bind({ mod = super .. "+" .. ctrl, key = "down",  exec = "hyprctl dispatch resizeactive 0 50" })

-- ── Media / Volume ─────────────────────────────────────────────────────────
hl.bind({ key = "XF86AudioRaiseVolume", exec = "pactl set-sink-volume @DEFAULT_SINK@ +5%" })
hl.bind({ key = "XF86AudioLowerVolume", exec = "pactl set-sink-volume @DEFAULT_SINK@ -5%" })
hl.bind({ key = "XF86AudioMute",        exec = "pactl set-sink-mute @DEFAULT_SINK@ toggle" })
hl.bind({ key = "XF86AudioMicMute",     exec = "pactl set-source-mute @DEFAULT_SOURCE@ toggle" })
hl.bind({ key = "XF86MonBrightnessUp",  exec = "brightnessctl set +5%" })
hl.bind({ key = "XF86MonBrightnessDown",exec = "brightnessctl set 5%-" })

-- ── Screenshots ────────────────────────────────────────────────────────────
hl.bind({ mod = super .. "+" .. shift, key = "S", exec = "hyprshot -m region --clipboard-only" })
hl.bind({ mod = super,       key = "P",     exec = "hyprshot -m output --clipboard-only" })

-- ── System ─────────────────────────────────────────────────────────────────
hl.bind({ mod = super,       key = "ESC",   exec = "$HOME/.config/waybar/scripts/power-menu.sh" })
hl.bind({ mod = super .. "+" .. alt, key = "Q", exec = "hyprctl dispatch exit" })
hl.bind({ mod = super .. "+" .. shift, key = "R", exec = "hyprctl reload" })
hl.bind({ mod = ctrl .. "+" .. alt, key = "Delete", exec = "hyprctl dispatch exit" })
