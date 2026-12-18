local mod = "SUPER"
local mainMod = "SUPER"

-- Applications
hl.bind(mod .. " + T", hl.dsp.exec_cmd("kitty"))
hl.bind(mod .. " + W", hl.dsp.exec_cmd("firefox"))
hl.bind(mod .. " + E", hl.dsp.exec_cmd("thunar"))
--hl.bind(mod .. " + RETURN", hl.dsp.exec_cmd("rofi -show drun -theme ~/.config/rofi/theme.rasi"))

-- Window management
hl.bind(mod .. " + Q", hl.dsp.window.close())
hl.bind(mod .. " + F", hl.dsp.window.float({
    action = "toggle",
}))

-- Focus
hl.bind(mod .. " + LEFT", hl.dsp.focus({direction = "left",}))
hl.bind(mod .. " + RIGHT", hl.dsp.focus({direction = "right",}))
hl.bind(mod .. " + UP", hl.dsp.focus({direction = "up",}))
hl.bind(mod .. " + DOWN", hl.dsp.focus({direction = "down",}))

-- Vim-style focus
hl.bind(mod .. " + H", hl.dsp.focus({direction = "left"}))
hl.bind(mod .. " + J", hl.dsp.focus({direction = "down"}))
hl.bind(mod .. " + K", hl.dsp.focus({direction = "up"}))
hl.bind(mod .. " + L", hl.dsp.focus({direction = "right"}))

-- Move windows
hl.bind(mod .. " + SHIFT + H", hl.dsp.window.move({direction = "left"}))
hl.bind(mod .. " + SHIFT + J", hl.dsp.window.move({direction = "down"}))
hl.bind(mod .. " + SHIFT + K", hl.dsp.window.move({direction = "up"}))
hl.bind(mod .. " + SHIFT + L", hl.dsp.window.move({direction = "right"}))
hl.bind(mod .. " + SHIFT + LEFT", hl.dsp.window.move({direction = "left"}))
hl.bind(mod .. " + SHIFT + DOWN", hl.dsp.window.move({direction = "down"}))
hl.bind(mod .. " + SHIFT + UP", hl.dsp.window.move({direction = "up"}))
hl.bind(mod .. " + SHIFT + RIGHT", hl.dsp.window.move({direction = "right"}))

-- Resize windows
hl.bind(mod .. " + CTRL + SHIFT + H",
    hl.dsp.window.resize({ x = -20, y = 0, relative = true }),
    { repeating = true })

hl.bind(mod .. " + CTRL + SHIFT + L",
    hl.dsp.window.resize({ x = 20, y = 0, relative = true }),
    { repeating = true })

hl.bind(mod .. " + CTRL + SHIFT + K",
    hl.dsp.window.resize({ x = 0, y = -20, relative = true }),
    { repeating = true })

hl.bind(mod .. " + CTRL + SHIFT + J",
    hl.dsp.window.resize({ x = 0, y = 20, relative = true }),
    { repeating = true })

hl.bind(mod .. " + CTRL + SHIFT + LEFT",
    hl.dsp.window.resize({ x = -20, y = 0, relative = true }),
    { repeating = true })

hl.bind(mod .. " + CTRL + SHIFT + RIGHT",
    hl.dsp.window.resize({ x = 20, y = 0, relative = true }),
    { repeating = true })

hl.bind(mod .. " + CTRL + SHIFT + UP",
    hl.dsp.window.resize({ x = 0, y = -20, relative = true }),
    { repeating = true })

hl.bind(mod .. " + CTRL + SHIFT + DOWN",
    hl.dsp.window.resize({ x = 0, y = 20, relative = true }),
    { repeating = true })



-- Window states
hl.bind(mod .. " + M", hl.dsp.window.fullscreen({
    mode = "maximized",
    action = "toggle",
}))

hl.bind(mod .. " + SHIFT + M", hl.dsp.window.fullscreen({
    mode = "fullscreen",
    action = "toggle",
}))


-- Mouse window management
hl.bind(mod .. " + mouse:272",
    hl.dsp.window.drag(),
    { mouse = true })

hl.bind(mod .. " + mouse:273",
    hl.dsp.window.resize(),
    { mouse = true })


-- Workspaces
for i = 1, 10 do
    local key = i % 10

    hl.bind(mod .. " + " .. key,
        hl.dsp.focus({workspace = i}))

    hl.bind(mod .. " + SHIFT + " .. key,
        hl.dsp.window.move({workspace = i}))
end

-- Cycle workspaces on active monitor
hl.bind(mod .. " + CTRL + RIGHT",
    hl.dsp.focus({ workspace = "e+1" }))

hl.bind(mod .. " + CTRL + LEFT",
    hl.dsp.focus({ workspace = "e-1" }))

-- Screenshots
hl.bind("PRINT", hl.dsp.exec_cmd(
    "grim -g \"$(slurp)\" ~/Pictures/screenshot.png"
))

-- Volume wheel
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(
    "wpctl set-volume -l 1.5 @DEFAULT_AUDIO_SINK@ 5%+"
))
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(
    "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"
))
-- Media controls
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd("playerctl play-pause"))


-- >>> chillpill-shell keybinds (managed)
local shellPath = os.getenv("HOME") .. "/Projects/ChillPill-Shell/qml"

hl.bind(mainMod .. " + CTRL + C", hl.dsp.exec_cmd('qs ipc -p "' .. shellPath .. '" call controlCenter toggle'))
hl.bind(mainMod .. " + CTRL + B", hl.dsp.exec_cmd('qs ipc -p "' .. shellPath .. '" call dashboard toggle'))
hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd('qs ipc -p "' .. shellPath .. '" call spotlight toggle'))
hl.bind(mainMod .. " + Escape", hl.dsp.exec_cmd('qs ipc -p "' .. shellPath .. '" call powerMenu toggle'))
hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd('qs ipc -p "' .. shellPath .. '" call wifiState toggle'))
hl.bind(mainMod .. " + SHIFT + B", hl.dsp.exec_cmd('qs ipc -p "' .. shellPath .. '" call bluetoothState toggle'))
hl.bind(mainMod .. " + SHIFT + T", hl.dsp.exec_cmd('qs ipc -p "' .. shellPath .. '" call theme toggle'))
hl.bind(mod .. " + B", hl.dsp.exec_cmd("chillpill-lock"))


--scroll wheel click -> close window
hl.bind(mod .. " + mouse:274", hl.dsp.window.close())


-- Choose next window split orientation
hl.bind(mod .. " + CTRL + H",
    hl.dsp.layout("preselect l"))

hl.bind(mod .. " + CTRL + V",
    hl.dsp.layout("preselect u"))
