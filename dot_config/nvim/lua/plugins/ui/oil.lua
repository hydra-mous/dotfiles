--  ██████╗ ██╗██╗     
-- ██╔═══██╗██║██║     
-- ██║   ██║██║██║     
-- ██║   ██║██║██║     
-- ╚██████╔╝██║███████╗
--  ╚═════╝ ╚═╝╚══════╝

local PERMISSION_GROUP = {
	r = "DiagnosticOk",
	w = "DiagnosticWarn",
	x = "DiagnosticError",
	["-"] = "NonText",
}

---@param permission_str string
---@return table[] highlights list of highlights
local function permission_highlight(permission_str)
	local highlights = {}
	for i = 1, #permission_str do
		local char = permission_str:sub(i, i)
		table.insert(highlights, { PERMISSION_GROUP[char] or "Normal", i - 1, i })
	end
	return highlights
end
---@type oil.ColumnSpec[]
local DETAIL_COLUMNS = {
	"icon",
	{ "permissions", highlight = permission_highlight },
	{ "size", highlight = "Special" },
	{ "mtime", highlight = "Comment", format = "%Y-%m-%d %H:%M:%S" },
}
---@type oil.ColumnSpec[]
local SIMPLE_COLUMNS = { "icon" }

return {
	{
		"stevearc/oil.nvim",
		lazy = false,

		---@module "oil"
		---@type oil.SetupOpts
		dependencies = {
			{ "nvim-tree/nvim-web-devicons" },
		},
		keys = {
			{ "-", "<CMD>Oil --float<CR>", desc = "Explorer: Open File-explorer ( Oil )" },
			{
				"<leader>-",
				function()
					require("oil").open(vim.fn.getcwd())
				end,
				desc = "File-explorerplorer: Open project root",
			},
		},

		---@module 'oil'
		---@type oil.SetupOpts
		opts = {
			default_file_explorer = true,
            columns = DETAIL_COLUMNS,
			delete_to_trash = true,
			prompt_save_on_select_new_entry = true,
			skip_confirm_for_simple_edits = true,
			watch_for_changes = true,
			constrain_cursor = "name",
			lsp_file_methods = {
				enabled = true,
				autosave_changes = "unmodified",
			},
			use_default_keymaps = false,
			view_options = {
				show_hidden = false,

				is_always_hidden = function(name)
					return name == ".." or name == ".git"
				end,
				natural_order = true,
				case_insensitive = true,
				sort = {
					-- sort order can be "asc" or "desc"
					-- see :help oil-columns to see which columns are sortable
					{ "type", "asc" },
					{ "name", "asc" },
					{ "mtime", "desc" },
				},
			},
			win_options = {
				signcolumn = "yes:2",
				cursorcolumn = false,
				foldcolumn = "0",
				spell = false,
				list = false,
				conceallevel = 3,
				concealcursor = "nvic",
				-- winbar = "%!v:lua.OilWinbar()",
			},
			float = {
				padding = 2,
				max_width = 0.7,
				max_height = 0.7,
				border = "rounded",
				preview_split = "right",
			},
			preview_win = {
				update_on_cursor_moved = true,
				preview_method = "fast_scratch",
			},
			keymaps = {
				["g?"]    = { "actions.show_help", mode = "n", desc = "Oil: Show help" },
				["<CR>"]  = { "actions.select", desc = "Open entry" },
				["<C-h>"] = { "actions.select", opts = { horizontal = true }, desc = "Open in split" },
				["<C-v>"] = { "actions.select", opts = { vertical = true }, desc = "Open in vsplit" },
				["<C-t>"] = { "actions.select", opts = { tab = true }, desc = "Open in new tab" },
				["<C-p>"] = { "actions.preview", desc = "Toggle preview" },
				["<C-r>"] = { "actions.refresh", desc = "Refresh" },
				["q"]     = { "actions.close", mode = "n", desc = "Close explorer" },
				["<Esc>"] = { "actions.close", mode = "n", desc = "Close explorer" },
				["gs"]    = { "actions.change_sort", mode = "n", desc = "Change sort" },
				["gx"]    = { "actions.open_external", desc = "Open with system app" },
				["g."]    = { "actions.toggle_hidden", mode = "n", desc = "Toggle hidden files" },
				["g\\"]   = { "actions.toggle_trash", mode = "n", desc = "Toggle trash view" },
				["gd"]    = {
					desc = "Toggle detail columns (size, mtime)",
					---Switch between icon-only and icon + size + mtime columns.
					callback = function()
						vim.g.oil_show_detail = not vim.g.oil_show_detail
						require("oil").set_columns(vim.g.oil_show_detail and DETAIL_COLUMNS or SIMPLE_COLUMNS)
					end,
				},
				["gy"] = {
					desc = "Yank absolute path",
					---Copy the absolute path of the entry under the cursor.
					callback = function()
						local oil = require("oil")
						local entry, dir = oil.get_cursor_entry(), oil.get_current_dir()
						if not entry or not dir then
							return
						end
						local path = dir .. entry.name
						vim.fn.setreg("+", path)
						vim.notify("Yanked: " .. path, vim.log.levels.INFO, { title = "Oil" })
					end,
				},
				["-"] = {
					desc = "Go to parent directory (confined to project root)",
					---Go up one directory, but never above the directory nvim was launched in.
					callback = function()
						local oil = require("oil")
						local dir = oil.get_current_dir()
						local root = vim.g.oil_root
						if dir and root and vim.fs.normalize(dir):gsub("/$", "") == root then
							vim.notify("Already at project root", vim.log.levels.WARN, { title = "Oil" })
							return
						end
						oil.open()
					end,
				},
				["_"] = {
					desc = "Go to project root",
					callback = function()
						require("oil").open(vim.g.oil_root)
					end,
				},
				["~"] = { "actions.cd", opts = { scope = "tab" }, mode = "n", desc = "Set tab cwd" },

				["<C-s>"] = false,
				["<C-c>"] = false,
				["<C-l>"] = false,
			},
		},

		config = function(_, opts)
			vim.g.oil_root = vim.fs.normalize(vim.fn.getcwd())
			vim.g.oil_show_detail = true
			---Winbar: path relative to the project root (so it stays short).
			---@return string
			function _G.OilWinbar()
				local bufnr = vim.api.nvim_win_get_buf(vim.g.statusline_winid)
				local dir = require("oil").get_current_dir(bufnr)
				if not dir then
					return vim.api.nvim_buf_get_name(bufnr)
				end
				dir = vim.fs.normalize(dir):gsub("/$", "")
				local root = vim.g.oil_root
				local rel = dir == root and "." or dir:gsub("^" .. vim.pesc(root) .. "/", "")
				return "  " .. rel
			end

			require("oil").setup(opts)
		end,
	},
	{
		"refractalize/oil-git-status.nvim",
		dependencies = { "stevearc/oil.nvim" },
		lazy = false, -- must be ready for the first oil buffer (`nvim .`)
		opts = {
			show_ignored = true, -- also mark ignored files
		},
	},
}
