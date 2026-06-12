#!/bin/bash
# Power menu for Waybar — uses rofi for interactive selection
# Options: Lock, Logout, Suspend, Reboot, Shutdown

entries="Lock\nLogout\nSuspend\nReboot\nShutdown"

selected=$(echo -e "$entries" | rofi -dmenu \
    -p "Power Menu" \
    -theme "$HOME/.config/rofi/powermenu.rasi" \
    -selected-row 0)

case "$selected" in
    Lock)
        hyprlock
        ;;
    Logout)
        hyprctl dispatch exit
        ;;
    Suspend)
        systemctl suspend
        ;;
    Reboot)
        systemctl reboot
        ;;
    Shutdown)
        systemctl poweroff
        ;;
esac
