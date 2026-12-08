-- lua/features/finder/config.lua
-- Feature flags for the finder group. Flip a value here instead of editing the specs.

---@class FinderConfig
---@field fff_grep boolean Register the fff live-grep keymap (`<leader>fL`).
---@field fff_preview boolean Show file previews inside fff.
local M = {
	-- fff has no option to exclude files by name (see features/finder/secrets.lua).
	-- If a secret file such as `.env` shows up in fff after you test it, set these to false.
	fff_grep = true,
	fff_preview = true,
}

return M
