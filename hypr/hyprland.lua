-- Hyprland config. Wiki: https://wiki.hypr.land/Configuring/
-- API reference for the installed version: /usr/share/hypr/stubs/hl.meta.lua

---------------------
---- MY PROGRAMS ----
---------------------

local terminal    = "kitty"
local fileManager = "thunar"
local menu        = "rofi"
local runMenu     = menu .. " -show drun"
local scripts     = "~/.config/hypr/scripts"


-------------------
---- AUTOSTART ----
-------------------

-- Runs once per session, not on config reload.
hl.on("hyprland.start", function()
    -- Cliphist
    hl.exec_cmd("wl-paste --type text --watch cliphist store")  -- Stores only text data
    hl.exec_cmd("wl-paste --type image --watch cliphist store") -- Stores only image data

    -- waybar is started by systemd (waybar.service), not here
    hl.exec_cmd("hyprpaper")
    hl.exec_cmd("hypridle")

    -- XDG Session for Screen Sharing
    hl.exec_cmd("dbus-update-activation-environment --systemd WAYLAND_DISPLAY XDG_CURRENT_DESKTOP")
end)

-- For libadwaita gtk4 apps you can use this command:
-- hl.exec_cmd([[gsettings set org.gnome.desktop.interface color-scheme "prefer-dark"]])

-- For gtk3 apps you need to install adw-gtk3 theme (in arch linux sudo pacman -S adw-gtk-theme)
-- hl.exec_cmd([[gsettings set org.gnome.desktop.interface gtk-theme "adw-gtk3-dark"]])


-------------------------------
---- ENVIRONMENT VARIABLES ----
-------------------------------

hl.env("XCURSOR_THEME", "breeze_cursors")
hl.env("XCURSOR_SIZE", "22")
hl.env("HYPRCURSOR_THEME", "breeze_cursors")
hl.env("HYPRCURSOR_SIZE", "22")

-- udev points this colon-free alias at the integrated GPU when available and
-- falls back to another DRM card otherwise (see 99-hyprland-gpu.rules).
hl.env("AQ_DRM_DEVICES", "/dev/dri/hyprland-dgpu:/dev/dri/hyprland-card")

-- For kde apps you need to install: sudo pacman -S qt5ct qt6ct kvantum kvantum breeze-icons
-- You will need to set dark theme for qt apps from kde more difficult thans with gnome :D:
-- hl.env("QT_QPA_PLATFORMTHEME", "qt6ct")


---------------------
---- PERMISSIONS ----
---------------------

-- Permission changes require a Hyprland restart and are not applied on-the-fly.

-- hl.config({ ecosystem = { enforce_permissions = true } })
-- hl.permission({ binary = "/usr/(bin|local/bin)/grim", type = "screencopy", mode = "allow" })
-- hl.permission({ binary = "/usr/(lib|libexec|lib64)/xdg-desktop-portal-hyprland", type = "screencopy", mode = "allow" })
-- hl.permission({ binary = "/usr/(bin|local/bin)/hyprpm", type = "plugin", mode = "allow" })


-----------------------
---- LOOK AND FEEL ----
-----------------------

local activeBorder = { colors = { "rgba(33ccffee)", "rgba(00ff99ee)" }, angle = 45 }
local moveBorder   = { colors = { "rgba(ff3366ee)", "rgba(ff9900ee)" }, angle = 45 }

local gapsIn   = 2
local gapsOut  = 4
local moveGaps = 25

hl.config({
    general = {
        gaps_in  = gapsIn,
        gaps_out = gapsOut,

        border_size = 2,

        col = {
            active_border   = activeBorder,
            inactive_border = "rgba(595959aa)",
        },

        -- Resize windows by clicking and dragging on borders and gaps
        resize_on_border = true,

        -- Please see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Tearing/ before you turn this on
        allow_tearing = false,

        layout = "dwindle",
    },

    decoration = {
        rounding       = 8,
        rounding_power = 2,

        -- Change transparency of focused and unfocused windows
        active_opacity   = 1.0,
        inactive_opacity = 0.95,

        shadow = {
            enabled      = true,
            range        = 4,
            render_power = 3,
            color        = "rgba(1a1a1aee)",
        },

        blur = {
            enabled  = true,
            size     = 3,
            passes   = 1,
            vibrancy = 0.1696,
        },
    },

    animations = {
        enabled = true,
    },

    dwindle = {
        preserve_split = true, -- You probably want this
    },

    master = {
        new_status = "master",
    },

    misc = {
        force_default_wallpaper = -1,    -- Set to 0 or 1 to disable the anime mascot wallpapers
        disable_hyprland_logo   = false, -- If true disables the random hyprland logo / anime girl background. :(
    },
})

hl.curve("easeOutQuint",   { type = "bezier", points = { { 0.23, 1 },    { 0.32, 1 } } })
hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
hl.curve("linear",         { type = "bezier", points = { { 0, 0 },       { 1, 1 } } })
hl.curve("almostLinear",   { type = "bezier", points = { { 0.5, 0.5 },   { 0.75, 1 } } })
hl.curve("quick",          { type = "bezier", points = { { 0.15, 0 },    { 0.1, 1 } } })

hl.animation({ leaf = "global",        enabled = true, speed = 10,   bezier = "default" })
hl.animation({ leaf = "border",        enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows",       enabled = true, speed = 4.79, bezier = "easeOutQuint" })
hl.animation({ leaf = "windowsIn",     enabled = true, speed = 4.1,  bezier = "easeOutQuint", style = "popin 87%" })
hl.animation({ leaf = "windowsOut",    enabled = true, speed = 1.49, bezier = "linear",       style = "popin 87%" })
hl.animation({ leaf = "fadeIn",        enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut",       enabled = true, speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade",          enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers",        enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn",      enabled = true, speed = 4,    bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut",     enabled = true, speed = 1.5,  bezier = "linear",       style = "fade" })
hl.animation({ leaf = "fadeLayersIn",  enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces",    enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesIn",  enabled = true, speed = 1.21, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "workspacesOut", enabled = true, speed = 1.94, bezier = "almostLinear", style = "fade" })
hl.animation({ leaf = "zoomFactor",    enabled = true, speed = 7,    bezier = "quick" })

-- "Smart gaps" / "No gaps when only": uncomment all if you wish to use that.
-- hl.workspace_rule({ workspace = "w[tv1]", gaps_out = 0, gaps_in = 0 })
-- hl.workspace_rule({ workspace = "f[1]",   gaps_out = 0, gaps_in = 0 })
-- hl.window_rule({ match = { float = false, workspace = "w[tv1]" }, border_size = 0, rounding = 0 })
-- hl.window_rule({ match = { float = false, workspace = "f[1]" },   border_size = 0, rounding = 0 })


---------------
---- INPUT ----
---------------

hl.config({
    input = {
        kb_layout  = "us",
        kb_variant = "",
        kb_model   = "",
        kb_options = "",
        kb_rules   = "",
        numlock_by_default = true,

        repeat_rate  = 45,
        repeat_delay = 400,

        follow_mouse = 2,
        float_switch_override_focus = 0,
        sensitivity = -0.3, -- -1.0 - 1.0, 0 means no modification.

        scroll_method      = "on_button_down",
        scroll_button      = 274,
        scroll_button_lock = true,

        touchpad = {
            natural_scroll = false,
        },
    },
})

hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

-- Example per-device config
hl.device({
    name        = "epic-mouse-v1",
    sensitivity = -0.5,
})


---------------------
---- KEYBINDINGS ----
---------------------

local mainMod = "ALT"

local function exec(keys, cmd, opts)
    hl.bind(keys, hl.dsp.exec_cmd(cmd), opts)
end

-- Highlight the active window and widen the gaps while ALT + SHIFT is held.
local movingWorkspace = nil

local function setMoveMode(workspace, border, extraGaps)
    hl.config({ general = { col = { active_border = border } } })
    hl.workspace_rule({
        workspace = workspace,
        gaps_in   = gapsIn + extraGaps,
        gaps_out  = gapsOut + extraGaps,
    })
end

local function enterMoveMode()
    local ws = hl.get_active_workspace()
    if not ws then return end
    movingWorkspace = ws.id > 0 and tostring(ws.id) or ("name:" .. ws.name)
    setMoveMode(movingWorkspace, moveBorder, moveGaps)
end

local function exitMoveMode()
    if not movingWorkspace then return end
    setMoveMode(movingWorkspace, activeBorder, 0)
    movingWorkspace = nil
end

hl.bind("ALT + Shift_L", enterMoveMode)
hl.bind("SHIFT + Alt_L", enterMoveMode)

local onRelease = { release = true, ignore_mods = true, transparent = true, non_consuming = true }
hl.bind("Shift_L", exitMoveMode, onRelease)
hl.bind("Alt_L",   exitMoveMode, onRelease)

-- Programs
exec(mainMod .. " + N",      "brave")
exec(mainMod .. " + Return", terminal)
exec(mainMod .. " + Q",      terminal)
exec(mainMod .. " + E",      fileManager)

hl.bind(mainMod .. " + SHIFT + Q",     hl.dsp.window.close())
hl.bind(mainMod .. " + SHIFT + Space", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + F",             hl.dsp.window.fullscreen())
hl.bind(mainMod .. " + Tab",           hl.dsp.focus({ last = true })) -- Alt tab switch

-- Vim-style directions
for key, direction in pairs({ H = "left", L = "right", K = "up", J = "down" }) do
    -- Change focus to other windows
    hl.bind(mainMod .. " + " .. key, hl.dsp.focus({ direction = direction }))
    -- Swap windows around
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.swap({ direction = direction }))
    -- Force move windows around
    hl.bind("CTRL + " .. mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ direction = direction }))
end

-- Workspaces 1-10 (10 is on key 0)
for i = 1, 10 do
    local key = i % 10
    hl.bind(mainMod .. " + " .. key,         hl.dsp.focus({ workspace = i }))
    hl.bind(mainMod .. " + SHIFT + " .. key, hl.dsp.window.move({ workspace = i }))
end

-- Move workspace across monitors
hl.bind(mainMod .. " + SHIFT + A", hl.dsp.workspace.move({ monitor = "l" }))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.workspace.move({ monitor = "d" }))
hl.bind(mainMod .. " + SHIFT + D", hl.dsp.workspace.move({ monitor = "u" }))
hl.bind(mainMod .. " + SHIFT + F", hl.dsp.workspace.move({ monitor = "r" }))

-- Resize active window by a fraction of its own size.
-- hl.dsp.window.resize only takes pixels, so percentages are computed here.
local function resizeBy(fx, fy)
    return function()
        local win = hl.get_active_window()
        if not win then return end
        local size = win.size
        hl.dispatch(hl.dsp.window.resize({
            x = math.floor(size.x * (1 + fx)) - size.x,
            y = math.floor(size.y * (1 + fy)) - size.y,
            relative = true,
        }))
    end
end

hl.bind(mainMod .. " + U", resizeBy(-0.02, 0), { repeating = true })
hl.bind(mainMod .. " + I", resizeBy(0, -0.02), { repeating = true })
hl.bind(mainMod .. " + O", resizeBy(0, 0.02),  { repeating = true })
hl.bind(mainMod .. " + P", resizeBy(0.02, 0),  { repeating = true })

-- Resize active window to half the monitor in each direction
hl.bind(mainMod .. " + Equal", function()
    local mon = hl.get_active_monitor()
    if not mon then return end
    local w, h = mon.width, mon.height -- physical pixels, before rotation
    if mon.transform % 2 == 1 then w, h = h, w end
    hl.dispatch(hl.dsp.window.resize({
        x = math.floor(w / mon.scale * 0.5),
        y = math.floor(h / mon.scale * 0.5),
    }))
end, { dont_inhibit = true })

-- Clipboard with rofi
exec("SUPER + V", "cliphist list | " .. menu .. " -dmenu -display-columns 2 | cliphist decode | wl-copy")

-- Home Button
exec("SUPER + Super_L", "sh -c 'pgrep -x rofi && pkill rofi || exec " .. runMenu .. "'", { release = true })

-- Restart Waybar
exec(mainMod .. " + SHIFT + E", "systemctl --user restart waybar")

-- Hyprshot
exec("SUPER + SHIFT + S",        "hyprshot -s -m region -- " .. scripts .. "/hyprshot-notify")
exec("SUPER + CTRL + SHIFT + S", "hyprshot -m region --raw | satty --filename -")
exec("SUPER + Print",            "hyprshot -s -m output -- " .. scripts .. "/hyprshot-notify")
exec("Print",                    "hyprshot -s -m window -- " .. scripts .. "/hyprshot-notify")

exec("SUPER + SHIFT + C", "hyprpicker -a")
exec("SUPER + L",         "hyprlock")
exec("SUPER + SHIFT + M", "hypruler")

-- OCR Screen Text
exec("SUPER + SHIFT + T", [[grim -g "$(slurp)" - | tesseract stdin stdout 2>/dev/null | wl-copy]])

-- Special workspace (scratchpad)
hl.bind(mainMod .. " + S",         hl.dsp.workspace.toggle_special("magic"))
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.window.move({ workspace = "special:magic" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys for volume and LCD brightness
local volumeUp   = scripts .. "/volume-up"
local volumeDown = "pactl set-sink-volume @DEFAULT_SINK@ -5%"

exec("XF86AudioRaiseVolume",  volumeUp,   { locked = true, repeating = true })
exec("XF86AudioLowerVolume",  volumeDown, { locked = true, repeating = true })
exec("XF86AudioMute",         "pactl set-sink-mute @DEFAULT_SINK@ toggle",     { locked = true })
exec("XF86AudioMicMute",      "pactl set-source-mute @DEFAULT_SOURCE@ toggle", { locked = true })
exec("XF86MonBrightnessUp",   "brightnessctl -e4 -n2 set 5%+", { locked = true, repeating = true })
exec("XF86MonBrightnessDown", "brightnessctl -e4 -n2 set 5%-", { locked = true, repeating = true })

-- Fn+prev / Fn+next arrive as mouse back/forward buttons from the Blade keyboard.
-- The device list limits these to that keyboard, so real mice keep back/forward.
local blade = { inclusive = true, list = { "razer-razer-blade-pro-1", "razer-razer-blade-pro" } }
exec("mouse:275", volumeDown, { locked = true, device = blade })
exec("mouse:276", volumeUp,   { locked = true, device = blade })

-- Requires playerctl
exec("XF86AudioNext",  "playerctl next",       { locked = true })
exec("XF86AudioPause", "playerctl play-pause", { locked = true })
exec("XF86AudioPlay",  "playerctl play-pause", { locked = true })
exec("XF86AudioPrev",  "playerctl previous",   { locked = true })


--------------------------------
---- WINDOWS AND WORKSPACES ----
--------------------------------

hl.window_rule({
    -- Ignore maximize requests from all apps. You'll probably like this.
    name  = "suppress-maximize-events",
    match = { class = ".*" },

    suppress_event = "maximize",
})

hl.window_rule({
    -- Fix some dragging issues with XWayland
    name  = "fix-xwayland-drags",
    match = {
        class      = "^$",
        title      = "^$",
        xwayland   = true,
        float      = true,
        fullscreen = false,
        pin        = false,
    },

    no_focus = true,
})

hl.window_rule({
    name  = "move-hyprland-run",
    match = { class = "hyprland-run" },

    move  = "20 monitor_h-120",
    float = true,
})

hl.window_rule({
    name  = "xwayland-video-bridge-fixes",
    match = { class = "xwaylandvideobridge" },

    no_initial_focus = true,
    no_focus         = true,
    no_anim          = true,
    no_blur          = true,
    max_size         = "1 1",
    opacity          = "0.0",
})

-- HyprEmoji config (SUPER + period)
dofile(os.getenv("HOME") .. "/.config/hypremoji/hypremoji.lua")

-- Added by hyprmoncfg: its generated monitor rules load last, so nothing before this can override the applied layout.
do local path = os.getenv("HOME") .. "/.config/hypr/hyprmoncfg-monitors.lua"; local file = io.open(path, "r"); if file then file:close(); dofile(path) end end
