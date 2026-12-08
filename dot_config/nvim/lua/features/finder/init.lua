-- lua/features/finder/telescope.lua
-- Options and extension loading for telescope.nvim.

local secrets = require("features.finder.secrets")

local M = {}

---Extensions loaded after `setup()`. Missing ones are skipped silently.
---@type string[]
M.extensions = { "fzf", "ui-select", "live_grep_args", "undo", "lazy", "noice", "dap" }



---@return table
function M.opts()
	local actions = require("telescope.actions")
	local themes = require("telescope.themes")
	local lga_actions = require("telescope-live-grep-args.actions")

	---@type string[]
	local vimgrep_arguments = {
		"rg",
		"--color=never",
		"--no-heading",
		"--with-filename",
		"--line-number",
		"--column",
		"--smart-case",
		"--hidden",
		"--glob=!**/.git/*",
	}
	vim.list_extend(vimgrep_arguments, secrets.rg_args())

	return {
		defaults = {
			prompt_prefix = "  ",
			selection_caret = " ",
			entry_prefix = "  ",
			sorting_strategy = "ascending",
			layout_strategy = "flex",
			layout_config = {
				prompt_position = "top",
				horizontal = { preview_width = 0.55 },
				width = 0.87,
				height = 0.80,
			},
			path_display = { "truncate" },
			winblend = 0,
			border = true,
			file_ignore_patterns = {
				"^%.git/",
				"node_modules/",
				"^target/", -- rust build output
				"%.lock$",
				"%.min%.js$",
			},
			vimgrep_arguments = vimgrep_arguments,
			buffer_previewer_maker = secrets.buffer_previewer_maker,
			mappings = {
				i = {
					["<C-j>"] = actions.move_selection_next,
					["<C-k>"] = actions.move_selection_previous,
					["<C-n>"] = actions.cycle_history_next,
					["<C-p>"] = actions.cycle_history_prev,
					["<C-d>"] = actions.preview_scrolling_down,
					["<C-u>"] = actions.preview_scrolling_up,
					["<C-q>"] = actions.smart_send_to_qflist + actions.open_qflist,
					["<Esc>"] = actions.close,
				},
				n = {
					["q"] = actions.close,
					["<C-q>"] = actions.smart_send_to_qflist + actions.open_qflist,
				},
			},
		},

		pickers = {
			find_files = {
				hidden = true,
				find_command = { "rg", "--files", "--hidden", "--glob", "!**/.git/*" },
			},
			buffers = {
				mappings = {
					i = { ["<C-x>"] = actions.delete_buffer },
					n = { ["dd"] = actions.delete_buffer },
				},
			},
		},

		extensions = {
			fzf = {
				fuzzy = true,
				override_generic_sorter = true,
				override_file_sorter = true,
				case_mode = "smart_case",
			},
			["ui-select"] = { themes.get_dropdown() },
			live_grep_args = {
				auto_quoting = true,
				mappings = {
					i = {
						-- Wrap the prompt in quotes, then append a flag (e.g. `"foo" -g *.lua`).
						["<C-g>"] = lga_actions.quote_prompt({ postfix = " -g " }),
						["<C-i>"] = lga_actions.quote_prompt({ postfix = " --iglob " }),
					},
				},
			},
			undo = {
				side_by_side = true,
				layout_strategy = "vertical",
				layout_config = { preview_height = 0.7 },
			},
		},
	}
end

---@param opts table Result of `M.opts()`.
function M.setup(opts)
	local telescope = require("telescope")
	telescope.setup(opts)

	-- `pcall` keeps startup safe if one extension is missing
	-- (fzf-native needs `make`; noice / dap are optional integrations).
	for _, ext in ipairs(M.extensions) do
		pcall(telescope.load_extension, ext)
	end
end

return M
