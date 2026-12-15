hl.monitor({
    output = "eDP-1",
    mode = "preferred",
    position = "auto",
    scale = "1.07",
})

local terminal = "kitty"
local floating_term_args = "--app-id floatingkitty"
local floating_term = terminal .. " " .. floating_term_args -- made for potentially different terminal for floating and scratchpad workspaces for future.

local np = "noctalia msg panel-toggle "
local fileManager = "luciole"
local menu = np .. "launcher"
local lock_screen = "noctalia msg session lock"
local clipboard = np .. "clipboard"
local colorPicker = "hyprpicker -a -n -r"
local emojiPicker = menu .. " '/emo '"
local grimblast_flags = "-f -n"
local mainMod = "SUPER" -- Sets "Windows" key as main modifier
local uwsm = "uwsm-app -- ";
local function bindM(keys, dsp, opts)
    hl.bind("SUPER + " .. keys, dsp, opts)
end
local function bindMS(keys, dsp, opts)
    bindM("SHIFT + " .. keys, dsp, opts)
end
local function bindMe(keys, cmd, opts)
    bindM(keys, hl.dsp.exec_cmd(cmd), opts)
end
local function bindMSe(keys, cmd, opts)
    bindMe("SHIFT + " .. keys, cmd, opts)
end

hl.config({
    general = {
        gaps_in = 5,
        gaps_out = 5,
        border_size = 2,
        resize_on_border = true,
        allow_tearing = false,
        layout = "dwindle",
    },

    decoration = {
        rounding = 10,
        rounding_power = 2,

        active_opacity = 1.0,
        inactive_opacity = 1.0,

        shadow = {
            enabled = true,
            range = 4,
            render_power = 3,
        },

        blur = {
            enabled = true,
            size = 3,
            passes = 3,
            vibrancy = 0.2696,
        },
    },
    ecosystem = { enforce_permissions = true },
    animations = {
        enabled = true,
    },
    xwayland = {
        force_zero_scaling = true
    };
})

-- Default curves and animations, see https://wiki.hypr.land/Configuring/Advanced-and-Cool/Animations/
hl.curve("easeOutQuint", { type = "bezier", points = { { 0.23, 1 }, { 0.32, 1 } } })
hl.curve("easeInOutCubic", { type = "bezier", points = { { 0.65, 0.05 }, { 0.36, 1 } } })
hl.curve("linear", { type = "bezier", points = { { 0, 0 }, { 1, 1 } } })
hl.curve("almostLinear", { type = "bezier", points = { { 0.5, 0.5 }, { 0.75, 1 } } })
hl.curve("quick", { type = "bezier", points = { { 0.15, 0 }, { 0.1, 1 } } })
hl.curve("mycurve", { type="bezier", points = {{0.16, 1.0}, { 0.3, 1.0}} })
hl.curve("rubber", { type = "spring", mass = 1, stiffness = 70, dampening = 10 })
hl.curve("win", { type="spring", mass = 1, stiffness = 320, dampening = 36 })

-- Default springs
hl.curve("easy", { type = "spring", mass = 1, stiffness = 71.2633, dampening = 15.8273644 })

hl.animation({ leaf = "global", enabled = true, speed = 10, bezier = "default" })
hl.animation({ leaf = "border", enabled = true, speed = 5.39, bezier = "easeOutQuint" })
hl.animation({ leaf = "windows", enabled = true, speed = 1.79, bezier = "default" })
hl.animation({ leaf = "windowsIn", enabled = true, speed = 3, spring = "win", style = "popin 85%" })
hl.animation({ leaf = "windowsOut", enabled = true, speed = 3, bezier = "mycurve", style = "popin 85%" })
hl.animation({ leaf = "windowsMove", enabled = true, speed = 3.6, spring = "win" })


-- hl.animation({ leaf = "windowsIn", enabled = true, speed = 0.49, spring = "easy", style = "popin 87%" })
-- hl.animation({ leaf = "windowsOut", enabled = true, speed = 0.49, bezier = "linear", style = "popin 87%" })
hl.animation({ leaf = "fadeIn", enabled = true, speed = 1.73, bezier = "almostLinear" })
hl.animation({ leaf = "fadeOut", enabled = true, speed = 1.46, bezier = "almostLinear" })
hl.animation({ leaf = "fade", enabled = true, speed = 3.03, bezier = "quick" })
hl.animation({ leaf = "layers", enabled = true, speed = 3.81, bezier = "easeOutQuint" })
hl.animation({ leaf = "layersIn", enabled = true, speed = 4, bezier = "easeOutQuint", style = "fade" })
hl.animation({ leaf = "layersOut", enabled = true, speed = 1.5, bezier = "linear", style = "fade" })
hl.animation({ leaf = "fadeLayersIn", enabled = true, speed = 1.79, bezier = "almostLinear" })
hl.animation({ leaf = "fadeLayersOut", enabled = true, speed = 1.39, bezier = "almostLinear" })
hl.animation({ leaf = "workspaces", enabled = true, speed = 4.5, bezier = "mycurve", style = "slide" })
hl.animation({ leaf = "zoomFactor", enabled = true, speed = 7, bezier = "quick" })

hl.config({
    dwindle = {
        preserve_split = true, -- You probably want this
    },
})
hl.config({
    master = {
        new_status = "master",
    },
})

hl.config({
    scrolling = {
        fullscreen_on_one_column = true,
    },
})

hl.config({
    misc = {
        force_default_wallpaper = 0,
        disable_hyprland_logo = true,
    },
})

hl.config({
    input = {
        kb_layout = "us",
        kb_variant = "",
        kb_model = "",
        -- kb_options = "caps:swapescape",
        kb_rules = "",

        follow_mouse = 1,

        sensitivity = 0,
        touchpad = {
            natural_scroll = true,
        },
    },
})

hl.gesture({
    fingers = 3,
    direction = "horizontal",
    action = "workspace",
    scale = 1.4;
})

-- Example per-device config
-- See https://wiki.hypr.land/Configuring/Advanced-and-Cool/Devices/ for more
hl.device({
    name = "epic-mouse-v1",
    sensitivity = -0.5,
})
bindMe("Q", uwsm .. terminal)
bindMe("E", uwsm .. fileManager)
bindMe("SPACE", menu)
bindMe("L", lock_screen)
bindMe("V", clipboard)
bindMe("Period", emojiPicker)

bindMSe("C", colorPicker)

bindMS("V", hl.dsp.window.float({ action = "toggle" }))

hl.bind("ALT + F4", hl.dsp.window.close())
hl.bind("ALT + TAB", hl.dsp.exec_cmd("noctalia msg window-switcher hold"))
bindM("F", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }))
bindMS("F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }))

hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit")) -- dwindle only

for _, dir in ipairs({ "up", "left", "right", "down" }) do
    bindM(dir, hl.dsp.focus({ direction = dir }))
end
for i = 1, 10 do
    local key = i % 10
    bindM(key, hl.dsp.focus({ workspace = i }))
    bindMS(key, hl.dsp.window.move({ workspace = i }))
end

bindMSe("Q", uwsm .. floating_term)


-- Screenshotting
hl.bind("Print", hl.dsp.exec_cmd("noctalia msg screenshot-region"))
bindMe("Print", "noctalia msg screenshot-fullscreen ")
bindMSe("Print", "noctalia msg screenshot-window")


hl.bind(mainMod .. " + T", hl.dsp.workspace.toggle_special("term"))

hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up", hl.dsp.focus({ workspace = "e-1" }))

hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(), { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

hl.bind(
    "XF86AudioRaiseVolume",
    hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
    { locked = true, repeating = true }
)
hl.bind(
    "XF86AudioLowerVolume",
    hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
    { locked = true, repeating = true }
)
hl.bind(
    "XF86AudioMute",
    hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
    { locked = true, repeating = true }
)
hl.bind(
    "XF86AudioMicMute",
    hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
    { locked = true, repeating = true }
)
hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%+"), { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd("brightnessctl -e4 -n2 set 5%-"), { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext", hl.dsp.exec_cmd("playerctl next"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd("playerctl previous"), { locked = true })

local suppressMaximizeRule = hl.window_rule({
    name = "suppress-maximize-events",
    match = { class = ".*" },
    suppress_event = "maximize",
})

hl.window_rule({
    match = { class = "floatingkitty" },
    float = true,
    size = { "monitor_w * 0.75", "monitor_h * 0.7" },
    center = true,
})

hl.window_rule({
    name = "fix-xwayland-drags",
    match = {
        class = "^$",
        title = "^$",
        xwayland = true,
        float = true,
        fullscreen = false,
        pin = false,
    },

    no_focus = true,
})


hl.layer_rule({
  name = "noctalia-blur",
  match = {
    namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$",
  },
  ignore_alpha = 0.5,
  blur = true,
  blur_popups = true,
})
hl.layer_rule({
  name = "noctalia-no-anim",
  match = {
    namespace = "^noctalia-(bar-.+|notification|dock|panel|attached-panel|osd|window-switcher)$",
  },
  no_anim = true,
})

require("noctalia").apply_theme()
