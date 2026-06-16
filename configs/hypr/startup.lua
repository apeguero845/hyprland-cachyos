-- Autostart applications
-- Uses hl.exec_once() to avoid starting apps multiple times on config reload

-- Status bar
hl.exec_once("waybar")

-- Wallpaper daemon (swww)
hl.exec_once("swww init")
hl.exec_once("swww img ~/.config/hypr/wallpapers/default.jpg --transition-fade")

-- Notifications
hl.exec_once("dunst")

-- Network manager tray
hl.exec_once("nm-applet --indicator")

-- Polkit authentication agent
hl.exec_once("/usr/lib/polkit-kde-authentication-agent-1")
