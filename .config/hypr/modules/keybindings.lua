local programs = require("modules.variables")

local mod = programs.mainMod
local bind = hl.bind
local dsp = hl.dsp

-- Applications

bind(mod .. " + RETURN", dsp.exec_cmd(programs.terminal))
bind(mod .. " + D", dsp.exec_cmd(programs.menu))
bind(mod .. " + E", dsp.exec_cmd(programs.fileManager))
bind(mod .. " + B", dsp.exec_cmd("firefox"))
bind(mod .. " + N", dsp.exec_cmd("swaync-client -t"))
bind(mod .. " + W", dsp.exec_cmd("waypaper"))

-- Window management

bind(mod .. " + SHIFT + Q", dsp.window.close())
bind(mod .. " + SHIFT + SPACE", dsp.window.float({ action = "toggle" }))
bind(mod .. " + P", dsp.window.pseudo())

-- Directional navigation

local directions = {
    H = "left",
    J = "down",
    K = "up",
    L = "right",
}

for key, direction in pairs(directions) do
    bind(mod .. " + " .. key,
        dsp.focus({ direction = direction }))
end

-- Workspaces

for i = 1, 10 do
    local key = i % 10

    bind(mod .. " + " .. key,
        dsp.focus({ workspace = i }))

    bind(mod .. " + SHIFT + " .. key,
        dsp.window.move({ workspace = i }))
end

-- Special workspace

bind(mod .. " + S",
    dsp.workspace.toggle_special("magic"))

bind(mod .. " + SHIFT + S",
    dsp.window.move({ workspace = "special:magic" }))

-- Mouse

bind(mod .. " + mouse_down",
    dsp.focus({ workspace = "e+1" }))

bind(mod .. " + mouse_up",
    dsp.focus({ workspace = "e-1" }))

bind(mod .. " + mouse:272",
    dsp.window.drag(), { mouse = true })

bind(mod .. " + mouse:273",
    dsp.window.resize(), { mouse = true })

-- Audio

bind("XF86AudioRaiseVolume",
    dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"),
    { locked = true, repeating = true })

bind("XF86AudioLowerVolume",
    dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),
    { locked = true, repeating = true })

bind("XF86AudioMute",
    dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),
    { locked = true })

bind("XF86AudioMicMute",
    dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),
    { locked = true })

-- Media

bind("XF86AudioNext", dsp.exec_cmd("playerctl next"))
bind("XF86AudioPrev", dsp.exec_cmd("playerctl previous"))
bind("XF86AudioPlay", dsp.exec_cmd("playerctl play-pause"))
bind("XF86AudioPause", dsp.exec_cmd("playerctl play-pause"))

-- Session

bind(mod .. " + SHIFT + E",
    dsp.exec_cmd("command -v hyprshutdown >/dev/null 2>&1 && hyprshutdown || hyprctl dispatch 'hl.dsp.exit()'"))

-- Clipboard

bind(mod .. " + V",
    dsp.exec_cmd("cliphist list | fuzzel --dmenu | cliphist decode | wl-copy"))

-- Screenshots

-- Full screen to clipboard
bind("Print",
    dsp.exec_cmd("grim - | wl-copy --type image/png"))

-- Selected region to clipboard
bind("SHIFT + Print",
    dsp.exec_cmd('grim -g "$(slurp)" - | wl-copy --type image/png'))

-- Selected region to editor
bind("CTRL + Print",
    dsp.exec_cmd('grim -g "$(slurp)" - | swappy -f -'))

-- Save full screenshot
bind(mod .. " + Print",
    dsp.exec_cmd('grim "$HOME/Pictures/Screenshots/$(date +%Y-%m-%d_%H-%M-%S).png"'))

-- Lock session
bind(mod .. " + SHIFT + L",
    dsp.exec_cmd("loginctl lock-session"))
