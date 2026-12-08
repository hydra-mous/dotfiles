local P = PHANTOM_WS
local mainMod = P.mainMod

-------------------------------------------------
-- WINDOW MANAGEMENT
-------------------------------------------------

hl.bind(mainMod .. " + Q",          hl.dsp.window.close(),                                                  { description = "Close window" })
hl.bind(mainMod .. " + SHIFT + Q",  hl.dsp.window.kill(),                                                   { description = "Kill window" })
hl.bind(mainMod .. " + L",          hl.dsp.exec_cmd("hyprlock -c ~/.config/hypr/hyprlock/hyprlock.conf"),   { description = "Lock Screen" })
hl.bind(mainMod .. " + V",          hl.dsp.window.float({ action = "toggle"}),                              { description = "Float window" })
hl.bind(mainMod .. " + F",          hl.dsp.window.fullscreen(),                                             { description = "Toggle fullscreen" })
hl.bind(mainMod .. " + J",          hl.dsp.layout("togglesplit"),                                           { description = "Toggle split layout" })

-- Focus
hl.bind(mainMod .. " + Left",       hl.dsp.focus({ direction = "left" }),  { description = "Focus left" })
hl.bind(mainMod .. " + Right",      hl.dsp.focus({ direction = "right" }), { description = "Focus right" })
hl.bind(mainMod .. " + Up",         hl.dsp.focus({ direction = "up" }),    { description = "Focus up" })
hl.bind(mainMod .. " + Down",       hl.dsp.focus({ direction = "down" }),  { description = "Focus down" })

-- Move window
hl.bind(mainMod .. " + SHIFT + Left",   hl.dsp.window.move({ direction = "left" }),  { description = "Move window left" })
hl.bind(mainMod .. " + SHIFT + Right",  hl.dsp.window.move({ direction = "right" }), { description = "Move window right" })
hl.bind(mainMod .. " + SHIFT + Up",     hl.dsp.window.move({ direction = "up" }),    { description = "Move window up" })
hl.bind(mainMod .. " + SHIFT + Down",   hl.dsp.window.move({ direction = "down" }),  { description = "Move window down" })

-- Resize
hl.bind(mainMod .. " + CTRL + Left",    hl.dsp.window.resize({ x = -40, y = 0, relative = true }), { description = "Resize narrower", repeating = true })
hl.bind(mainMod .. " + CTRL + Right",   hl.dsp.window.resize({ x = 40,  y = 0, relative = true }), { description = "Resize wider",    repeating = true })
hl.bind(mainMod .. " + CTRL + Up",      hl.dsp.window.resize({ x = 0, y = -40, relative = true }), { description = "Resize shorter",  repeating = true })
hl.bind(mainMod .. " + CTRL + Down",    hl.dsp.window.resize({ x = 0, y = 40,  relative = true }), { description = "Resize taller",   repeating = true })

-------------------------------------------------
-- MULTI-MONITOR
-------------------------------------------------
hl.bind(mainMod .. " + ALT + Left",     hl.dsp.focus({ monitor = "left" }),  { description = "Focus monitor left" })
hl.bind(mainMod .. " + ALT + Right",    hl.dsp.focus({ monitor = "right" }), { description = "Focus monitor right" })
hl.bind(mainMod .. " + ALT + Up",       hl.dsp.focus({ monitor = "up" }),    { description = "Focus monitor up" })
hl.bind(mainMod .. " + ALT + Down",     hl.dsp.focus({ monitor = "down" }),  { description = "Focus monitor down" })

hl.bind(mainMod .. " + ALT + SHIFT + Left",   hl.dsp.window.move({ monitor = "left" }),  { description = "Move to monitor left" })
hl.bind(mainMod .. " + ALT + SHIFT + Right",  hl.dsp.window.move({ monitor = "right" }), { description = "Move to monitor right" })
hl.bind(mainMod .. " + ALT + SHIFT + Up",     hl.dsp.window.move({ monitor = "up" }),    { description = "Move to monitor up" })
hl.bind(mainMod .. " + ALT + SHIFT + Down",   hl.dsp.window.move({ monitor = "down" }),  { description = "Move to monitor down" })

hl.bind(mainMod .. " + CTRL + ALT + Left",    hl.dsp.workspace.move({ monitor = "left" }),  { description = "Send workspace left" })
hl.bind(mainMod .. " + CTRL + ALT + Right",   hl.dsp.workspace.move({ monitor = "right" }), { description = "Send workspace right" })
hl.bind(mainMod .. " + CTRL + ALT + Up",      hl.dsp.workspace.move({ monitor = "up" }),    { description = "Send workspace up" })
hl.bind(mainMod .. " + CTRL + ALT + Down",    hl.dsp.workspace.move({ monitor = "down" }),  { description = "Send workspace down" })

-------------------------------------------------
-- APPLICATIONS (SUPER + SHIFT)
-------------------------------------------------
hl.bind("CTRL + SHIFT + Escape",      hl.dsp.exec_cmd("henshin-app taskManager"),     { description = "Task Manager" })
hl.bind(mainMod .. " + SPACE",        hl.dsp.exec_cmd( P.applauncher ),                    { description = "App Launcher" })
hl.bind(mainMod .. " + RETURN",       hl.dsp.exec_cmd( P.terminal ),                        { description = "Terminal" })
hl.bind(mainMod .. " + Slash",        hl.dsp.global("henshin:cheatsheetToggle"),      { description = "Cheat sheet" })

hl.bind(mainMod .. " + SHIFT + A",    hl.dsp.exec_cmd("henshin-app agent"),           { description = "AI Agent" })
hl.bind(mainMod .. " + SHIFT + B",    hl.dsp.exec_cmd("henshin-app browser"),         { description = "Browser" })
hl.bind(mainMod .. " + SHIFT + C",    hl.dsp.exec_cmd("henshin-app code"),            { description = "Code Editor" })
hl.bind(mainMod .. " + SHIFT + D",    hl.dsp.exec_cmd("henshin-app discord"),         { description = "Discord" })
hl.bind(mainMod .. " + SHIFT + E",    hl.dsp.exec_cmd("henshin-app fileManager"),     { description = "File Manager" })
hl.bind(mainMod .. " + SHIFT + F",    hl.dsp.exec_cmd("henshin-app fileSearch"),      { description = "File Search" })
hl.bind(mainMod .. " + SHIFT + G",    hl.dsp.exec_cmd("henshin-app lazygit"),         { description = "LazyGit" })
hl.bind(mainMod .. " + SHIFT + H",    hl.dsp.exec_cmd("henshin-app btop"),            { description = "System Monitor" })
hl.bind(mainMod .. " + SHIFT + I",    hl.dsp.exec_cmd("henshin-app settings"),        { description = "System Settings" })
hl.bind(mainMod .. " + SHIFT + K",    hl.dsp.exec_cmd("henshin-app password"),        { description = "Password Manager" })
hl.bind(mainMod .. " + SHIFT + L",    hl.dsp.exec_cmd("henshin-app localsend"),       { description = "LocalSend" })
hl.bind(mainMod .. " + SHIFT + M",    hl.dsp.exec_cmd("henshin-app music"),           { description = "Music Player" })
hl.bind(mainMod .. " + SHIFT + N",    hl.dsp.exec_cmd("henshin-app network"),         { description = "Network Manager" })
hl.bind(mainMod .. " + SHIFT + O",    hl.dsp.exec_cmd("henshin-app obsidian"),        { description = "Obsidian" })
hl.bind(mainMod .. " + SHIFT + P",    hl.dsp.exec_cmd("henshin-app photos"),          { description = "Photos" })
hl.bind(mainMod .. " + SHIFT + R",    hl.dsp.exec_cmd("henshin-app remote"),          { description = "Remote Desktop" })
hl.bind(mainMod .. " + SHIFT + S",    hl.dsp.exec_cmd("henshin-app screenshot"),      { description = "Screenshot (quick)" })
hl.bind(mainMod .. " + SHIFT + T",    hl.dsp.exec_cmd("henshin-app telegram"),        { description = "Telegram" })
hl.bind(mainMod .. " + SHIFT + V",    hl.dsp.exec_cmd("henshin-app volume"),          { description = "Volume Mixer" })
hl.bind(mainMod .. " + SHIFT + W",    hl.dsp.exec_cmd("henshin-app weather"),         { description = "Weather" })
hl.bind(mainMod .. " + SHIFT + X",    hl.dsp.exec_cmd("henshin-app x"),               { description = "X (Twitter)" })
hl.bind(mainMod .. " + SHIFT + Y",    hl.dsp.exec_cmd("henshin-app youtube"),         { description = "YouTube" })
hl.bind(mainMod .. " + SHIFT + Z",    hl.dsp.exec_cmd("henshin-app lazyvim"),         { description = "LazyVim" })

-------------------------------------------------
-- SYSTEM MENUS (SUPER + CTRL)  ← Phần quan trọng
-------------------------------------------------
hl.bind(mainMod .. " + CTRL + A",     hl.dsp.exec_cmd("henshin-menu audio"),           { description = "Audio / Mic Mixer" })
hl.bind(mainMod .. " + CTRL + B",     hl.dsp.exec_cmd("henshin-menu bluetooth"),       { description = "Bluetooth Manager" })
hl.bind(mainMod .. " + CTRL + C",     hl.dsp.exec_cmd("henshin-menu clipboard"),       { description = "Clipboard Manager" })
hl.bind(mainMod .. " + CTRL + D",     hl.dsp.exec_cmd("henshin-menu display"),         { description = "Display (Reso / Scale / FPS)" })
hl.bind(mainMod .. " + CTRL + E",     hl.dsp.exec_cmd("henshin-menu emoji"),           { description = "Emoji Picker" })
hl.bind(mainMod .. " + CTRL + H",     hl.dsp.exec_cmd("henshin-menu hardware"),        { description = "Hardware Info" })
hl.bind(mainMod .. " + CTRL + N",     hl.dsp.exec_cmd("henshin-menu notification"),    { description = "Notification Center" })
hl.bind(mainMod .. " + CTRL + P",     hl.dsp.exec_cmd("henshin-menu power"),           { description = "Power Menu" })
hl.bind(mainMod .. " + CTRL + S",     hl.dsp.exec_cmd("henshin-menu screenshot"),      { description = "Screenshot Manager" })
hl.bind(mainMod .. " + CTRL + W",     hl.dsp.exec_cmd("henshin-menu wallpaper"),       { description = "Wallpaper Manager" })

-- Wallpaper nhanh
hl.bind(mainMod .. " + CTRL + SPACE",         hl.dsp.exec_cmd("henshin-menu wallpaper-pick"),   { description = "Pick Wallpaper" })
hl.bind(mainMod .. " + CTRL + SHIFT + SPACE", hl.dsp.exec_cmd("henshin-menu wallpaper-random"), { description = "Random Wallpaper" })

-------------------------------------------------
-- MOUSE
-------------------------------------------------
hl.bind(mainMod .. " + mouse:272",    hl.dsp.window.drag(),                 { description = "Drag window" })
hl.bind(mainMod .. " + mouse:273",    hl.dsp.window.resize(),               { description = "Resize window" })
hl.bind(mainMod .. " + mouse_down",   hl.dsp.focus({ workspace = "r+1" }),  { description = "Next workspace" })
hl.bind(mainMod .. " + mouse_up",     hl.dsp.focus({ workspace = "r-1" }),  { description = "Previous workspace" })

-------------------------------------------------
-- WORKSPACES
-------------------------------------------------
for i = 1, 10 do
  local key = i % 10
  hl.bind(mainMod .. " + " .. key,          hl.dsp.focus({ workspace = i }),                      { description = "Focus workspace " .. i })
  hl.bind(mainMod .. " + SHIFT + " .. key,  hl.dsp.window.move({ workspace = i, follow = true }), { description = "Move to workspace " .. i })
  hl.bind(mainMod .. " + ALT + " .. key,    hl.dsp.window.move({ workspace = i, silent = true }), { description = "Move silently to workspace " .. i })
end

-------------------------------------------------
-- HARDWARE KEYS
-------------------------------------------------
hl.bind("XF86AudioRaiseVolume",   hl.dsp.exec_cmd("wpctl set-volume -l 1.5 @DEFAULT_AUDIO_SINK@ 5%+"),     { locked = true, repeating = true, description = "Volume up" })
hl.bind("XF86AudioLowerVolume",   hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),     { locked = true, repeating = true, description = "Volume down" })
hl.bind("XF86AudioMute",          hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),      { locked = true, description = "Mute" })
hl.bind("XF86AudioMicMute",       hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),  { locked = true, description = "Mute mic" })

hl.bind("XF86AudioNext",          hl.dsp.exec_cmd("playerctl next"),       { locked = true, description = "Next track" })
hl.bind("XF86AudioPrev",          hl.dsp.exec_cmd("playerctl previous"),   { locked = true, description = "Previous track" })
hl.bind("XF86AudioPlay",          hl.dsp.exec_cmd("playerctl play"),       { locked = true, description = "Play" })
hl.bind("XF86AudioPause",         hl.dsp.exec_cmd("playerctl pause"),      { locked = true, description = "Pause" })

hl.bind("XF86MonBrightnessUp",    hl.dsp.exec_cmd("brightnessctl set 5%+"), { locked = true, repeating = true, description = "Brightness up" })
hl.bind("XF86MonBrightnessDown",  hl.dsp.exec_cmd("brightnessctl set 5%-"), { locked = true, repeating = true, description = "Brightness down" })

