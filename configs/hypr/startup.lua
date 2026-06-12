-- Autostart applications
-- Uses hl.exec_once() to avoid starting apps multiple times on config reload

-- Status bar
hl.exec_once("waybar")

-- Wallpaper
hl.exec_once("hyprpaper")

-- Notifications
hl.exec_once("dunst")

-- Network manager tray
hl.exec_once("nm-applet --indicator")

-- Polkit authentication agent
hl.exec_once("/usr/lib/polkit-kde-authentication-agent-1")

-- Configure wallpaper via hyprpaper
-- (hyprpaper reads ~/.config/hypr/hyprpaper.conf)
hl.exec_once("hyprctl hyprpaper wallpaper ,~/.config/hypr/wallpapers/default.jpg")
