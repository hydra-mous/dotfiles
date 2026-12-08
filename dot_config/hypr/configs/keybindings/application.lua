
require("configs.variables")

local taskManager = "sh -c 'command -v btop && kitty -e btop'"
local cheatSheet = ""
local appLauncher = "rofi -show drun"
local terminal = "kitty"


local agent = ""
local browser = ""
local codeEditor = ""
local discordClient = ""
local fileManager = ""
local fileSearch = ""
local gitClient = ""
local systemMonitor = "kitty -e btop"
local systemSetting = ""
local passwordManager = ""
local localSend = ""
local musicPlayer = ""
local networkManager = ""
local obsidian = ""
local photoManager = ""
local remoteDesktop = ""
local screenshot = ""
local telegram = ""
local volumeMixer = ""
local weatherManager = ""
local xWeb = ""
local youtube = ""
local lazyVim = "sh -c 'command -v nvim && nvim'"

hl.bind("CTRL + SHIFT + Escape", hl.dsp.exec_cmd(taskManager), { description = "Application: Task Manager" })

hl.bind(mainMod .. " + SPACE", hl.dsp.exec_cmd(appLauncher), { description = "Application: Menu applications" })

hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd(terminal), { description = "Application: Terminal" })

hl.bind(mainMod .. " + Slash", hl.dsp.exec_cmd(cheatSheet), { description = "Application: Cheat sheet toggle" })

hl.bind(mainMod .. " + SHIFT + A", hl.dsp.exec_cmd(agent), { description = "Application: Open AI Agent" })

hl.bind(mainMod .. " + SHIFT + B", hl.dsp.exec_cmd(browser), { description = "Application: Browser (default: Brave)" })

hl.bind(mainMod .. " + SHIFT + C", hl.dsp.exec_cmd(codeEditor), { description = "Application: Code Editor (default: Visual Studio Code)" })

hl.bind(mainMod .. " + SHIFT + D", hl.dsp.exec_cmd(discordClient), { description = "Application: Discord" })

hl.bind(mainMod .. " + SHIFT + E", hl.dsp.exec_cmd(fileManager), { description = "Application: File Manager" })

hl.bind(mainMod .. " + SHIFT + F", hl.dsp.exec_cmd(fileSearch), { description = "Application: File Search" })

hl.bind(mainMod .. " + SHIFT + G", hl.dsp.exec_cmd(gitClient), { description = "Application: Lazy Git" })

hl.bind(mainMod .. " + SHIFT + H", hl.dsp.exec_cmd(taskManager), { description = "Application: System monitor (btop)" })

hl.bind(mainMod .. " + SHIFT + I", hl.dsp.exec_cmd(systemSetting), { description = "Application: System Setting" })

hl.bind(mainMod .. " + SHIFT + K", hl.dsp.exec_cmd(passwordManager), { description = "Application: Password manager" })

hl.bind(mainMod .. " + SHIFT + L", hl.dsp.exec_cmd(localSend), { description = "Application: Local Send" })

hl.bind(mainMod .. " + SHIFT + M", hl.dsp.exec_cmd(musicPlayer), { description = "Application: Music player (Spotify)" })

hl.bind(mainMod .. " + SHIFT + N", hl.dsp.exec_cmd(networkManager), { description = "Application: Network Manager" })

hl.bind(mainMod .. " + SHIFT + O", hl.dsp.exec_cmd(obsidian), { description = "Application: Obsidian" })

hl.bind(mainMod .. " + SHIFT + P", hl.dsp.exec_cmd(photoManager), { description = "Application: Photos Manager" })

hl.bind(mainMod .. " + SHIFT + R", hl.dsp.exec_cmd(remoteDesktop), { description = "Application: Remote Desktop" })

hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd(screenshot), { description = "Application: Screenshot" })

hl.bind(mainMod .. " + SHIFT + T", hl.dsp.exec_cmd(telegram), { description = "Application: Telegram" })

hl.bind(mainMod .. " + SHIFT + V", hl.dsp.exec_cmd(volumeMixer), { description = "Application: Volume Mixer" })

hl.bind(mainMod .. " + SHIFT + W", hl.dsp.exec_cmd(weatherManager), { description = "Application: Weather" })

hl.bind(mainMod .. " + SHIFT + X", hl.dsp.exec_cmd(xWeb), { description = "Application: Web App X" })

hl.bind(mainMod .. " + SHIFT + Y", hl.dsp.exec_cmd(youtube), { description = "Application: YouTube" })

hl.bind(mainMod .. " + SHIFT + Z", hl.dsp.exec_cmd(lazyVim), { description = "Application: Lazy Vim" })

