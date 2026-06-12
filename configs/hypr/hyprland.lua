-- Hyprland Config — hyprland.lua
-- Entry point. Loads modular configs.
-- Hyprland 0.55+ Lua syntax.
-- See: https://wiki.hypr.land/Configuring/Start

require("monitors")
require("binds")
require("startup")

-- Input
hl.config({
    input = {
        kb_layout = "us",
        kb_variant = "",
        kb_model = "",
        kb_options = "",
        kb_rules = "",

        follow_mouse = 1,
        touchpad = {
            natural_scroll = false,
            disable_while_typing = true,
            drag_lock = false,
        },
        sensitivity = 0,
        accel_profile = "flat",
    }
})

-- General
hl.config({
    general = {
        gaps_in = 5,
        gaps_out = 10,
        border_size = 2,
        "col.active_border" = "rgba(89b4faff)",
        "col.inactive_border" = "rgba(45475aff)",
        cursor_inactive_timeout = 3,
        layout = "dwindle",
        no_cursor_warps = false,
        resize_on_border = false,
        extend_border_grab_area = 15,
        hover_icon_on_border = true,
    }
})

-- Decoration
hl.config({
    decoration = {
        rounding = 10,
        active_opacity = 1.0,
        inactive_opacity = 1.0,
        fullscreen_opacity = 1.0,

        shadow = {
            enabled = true,
            range = 4,
            render_power = 3,
            color = "rgba(1e1e2e88)",
        },

        blur = {
            enabled = true,
            size = 4,
            passes = 2,
            new_optimizations = true,
            xray = false,
            noise = 0,
            contrast = 1.0,
            brightness = 1.0,
            popups = true,
            popups_ignorealpha = 0.2,
        },
    }
})

-- Animations
hl.config({
    animations = {
        enabled = true,
        bezier = {
            { name = "wind", points = { 0.11, 0, 0.38, 0.99 } },
            { name = "winIn", points = { 0.12, 0, 0.39, 0.99 } },
            { name = "winOut", points = { 0.49, 1, 0.76, 0.99 } },
        },
        animation = {
            { name = "windows", style = "slide", duration = 4, curve = "wind" },
            { name = "windowsIn", style = "slide", duration = 4, curve = "winIn" },
            { name = "windowsOut", style = "slide", duration = 4, curve = "winOut" },
            { name = "fade", style = "fade", duration = 3, curve = "wind" },
            { name = "workspaces", style = "slide", duration = 3, curve = "wind" },
            { name = "border", style = "border", duration = 5, curve = "wind" },
        },
    }
})

-- Window rules
hl.config({
    windowrule = {
        { rule = "float, class:^(pavucontrol)$" },
        { rule = "float, class:^(blueberry)$" },
        { rule = "float, class:^(nm-connection-editor)$" },
        { rule = "float, title:^(Open File)$" },
        { rule = "size 60% 60%, class:^(pavucontrol)$" },
        { rule = "center, class:^(pavucontrol)$" },
        { rule = "opacity 0.9 override 0.9 override, class:^(kitty)$" },
        { rule = "opacity 0.9 override 0.9 override, class:^(Alacritty)$" },
    }
})

-- Load environment variables
local env_file = io.open(os.getenv("HOME") .. "/.config/hypr/env.conf", "r")
if env_file then
    for line in env_file:lines() do
        -- env.conf lines: env = KEY,VALUE
        local key, value = line:match("env%s*=%s*(.-),%s*(.*)")
        if key and value then
            hl.env({ key = key, value = value })
        end
    end
    env_file:close()
end
