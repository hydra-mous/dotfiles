require("configs.variables")




-- ACTIONS
hl.bind(mainMod .. " + Q", hl.dsp.window.close(), { description = "Action: Kill active window"})
-- hl.bind(mainMod .. " + Q", hl.dsp.exec_cmd(killActive), { description = "Action: Kill active window"})
hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({mode = "fullscreen", action = "toggle"}), { description = "Toggle fullscreen"})
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd("hyprlock -c ~/.config/hypr/hyprlock/hyprlock.conf"), { description = "Action: Lock screen"})
hl.bind(mainMod .. " + V", hl.dsp.window.float({ action = "toggle" }))
hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())





-- -- Advanced2
-- hl.bind(mainMod .. " + CTRL + PRINT", hl.dsp.exec_cmd(extract_text), { description = "Agent: Extract Text (OCR)"})
