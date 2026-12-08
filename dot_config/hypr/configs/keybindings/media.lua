local raiseVolume = "wpctl set-volume -l 1.5 @DEFAULT_AUDIO_SINK@ 5%+"
local lowerVolume = "wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"
local muteVolume = "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"
local muteMicrophone = "wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"

local nextAudio = "playerctl next"
local previousAudio = "playerctl previous"
local pauseAudio = "playerctl play-pause"
local playAudio = "playerctl play-pause"

local increaseBrightness = "brightnessctl -e4 -n2 set 5%+"
local decreaseBrightness = "brightnessctl -e4 -n2 set 5%-"


-- Audio
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd(raiseVolume), { locked = true, repeating = true, description = "Raise volume" })

hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd(lowerVolume), { locked = true, repeating = true, description = "Lower volume" })

hl.bind("XF86AudioMute", hl.dsp.exec_cmd(muteVolume), { locked = true, repeating = true, description = "Mute audio" })

hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd(muteMicrophone), { locked = true, repeating = true, description = "Mute microphone" })

hl.bind("XF86AudioNext", hl.dsp.exec_cmd(nextAudio), { locked = true, description = "Next track" })

hl.bind("XF86AudioPrev", hl.dsp.exec_cmd(previousAudio), { locked = true, description = "Previous track" })

hl.bind("XF86AudioPlay", hl.dsp.exec_cmd(playAudio), { locked = true, description = "Play audio" })

hl.bind("XF86AudioPause", hl.dsp.exec_cmd(pauseAudio), { locked = true, description = "Pause audio" })

hl.bind("XF86MonBrightnessUp", hl.dsp.exec_cmd(increaseBrightness), { locked = true, repeating = true, description = "Increase brightness" })

hl.bind("XF86MonBrightnessDown", hl.dsp.exec_cmd(decreaseBrightness), { locked = true, repeating = true, description = "Decrease brightness" })
