-- lua/features/finder/fff.lua
-- Options for fff.nvim. Only values that differ from fff's defaults are listed.
--
-- Known limitation: fff has no option to exclude files by name, so the secret filters
-- in features/finder/secrets.lua cannot be applied here. Check how fff treats `.env`
-- in your projects (see the test steps in the README of this feature) and use the
-- flags in features/finder/config.lua if it shows them.

local config = require("features.finder.config")

local M = {}

---@return table
function M.opts()
	return {
		prompt = "> ",
		title = "Files",
		max_results = 100,
		lazy_sync = true, -- index only when the picker opens
		wrap_around = true,
		follow_symlinks = false,

		-- Safety net on top of util.cwd_is_safe(): never index `$HOME` or `/`.
		enable_home_dir_scanning = false,
		enable_fs_root_scanning = false,

		layout = {
			height = 0.8,
			width = 0.8,
			prompt_position = "top",
			preview_position = "right",
			preview_size = 0.5,
			path_shorten_strategy = "middle",
		},

		file_picker = {
			fuzzy_query_highlighting = true,
		},

		preview = {
			enabled = config.fff_preview,
			max_size = 1 * 1024 * 1024,
			line_numbers = true,
		},

		keymaps = {
			-- Same movement keys as the telescope prompt.
			move_up = { "<Up>", "<C-p>", "<C-k>" },
			move_down = { "<Down>", "<C-n>", "<C-j>" },
		},

		git = {
			status_text_color = true, -- color file names by git status
		},

		grep = {
			max_file_size = 2 * 1024 * 1024,
			max_matches_per_file = 50,
		},

		logging = {
			log_level = "warn",
			retain_runs = 5,
		},
	}
end

return M
