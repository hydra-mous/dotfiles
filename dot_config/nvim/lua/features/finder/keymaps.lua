local utils = require("features.finder.utils")

local M = {}

---@param picker string Name of picker function in "telescope.builtin"
---@param opts? table Picker custom configuration
---@return fun()
local function pick(picker, opts)
	return function()
		require("telescope.builtin")[picker](opts or {})
	end
end

---Same as `tpick`, but refuses to run in `$HOME` or `/`.
---@param picker string
---@param opts? table
---@return fun()
local function pick_scoped(picker, opts)
	return utils.guarded(pick(picker, opts))
end

local function fff(action, opts)
	return utils.guarded(function()
		local resolved = type(opts) == "function" and opts() or opts
		require("fff")[action](resolved)
	end)
end

---@return LazyKeySpec[]
function M.telescope()
	local prefix = "<leader>f"
	return {
		{
			prefix .. "b",
			pick("buffers", { sort_mru = true, ignore_current_buffer = true }),
			desc = "[FIND]: Buffers",
		},
		{
			prefix .. "r",
			pick("oldfiles", { only_cwd = true }),
			desc = "[FIND]: Recent files ( cwd ) ",
		},
		{
			prefix .. "G",
			pick_scoped("git_files"),
			desc = "[FIND]: Git files ",
		},

		{
			prefix .. "g",
			utils.guarded(function()
				require("telescope").extensions.live_grep_args.live_grep_args()
			end),
			desc = "[FIND]: Live grep (args) ",
		},
		{
			prefix .. "w",
			pick_scoped("grep_string"),
			mode = { "n", "v" },
			desc = "[FIND]: Grep words under cursor ",
		},
		{
			prefix .. "O",
			pick("live_grep", { grep_open_files = true }),
			desc = "[FIND]: Grep current open buffer",
		},
		{
			prefix .. "/",
			pick("current_buffer_fuzzy_find"),
			desc = "[FIND]: Search in current buffer",
		},

		-- NEOVIM
		{ prefix .. "?", pick("help_tags"), desc = "[FIND]: Help Tags" },
		{ prefix .. "k", pick("keymaps"), desc = "[FIND]: Keymaps" },
		{ prefix .. "c", pick("commands"), desc = "[FIND]: Commands" },
		{ prefix .. "o", pick("vim_options"), desc = "[FIND]: Options" },
		{ prefix .. "m", pick("marks"), desc = "[FIND]: Marks" },
		{ prefix .. "j", pick("jumplist"), desc = "[FIND]: Jumplist" },
		{ prefix .. "R", pick("resume"), desc = "[FIND]: Resume last picker" },

		-- LSP
		{ prefix .. "d", pick("diagnostics", { bufnr = 0 }), desc = "[FIND]: Diagnostic ( buffer )" },
		{ prefix .. "D", pick("diagnostics"), desc = "[FIND]: Diagnostic ( workspace )" },
		{ prefix .. "s", pick("lsp_document_symbols"), desc = "[FIND]: Document symbols" },
		{ prefix .. "S", pick("lsp_dynamic_workspace_symbols"), desc = "[FIND]: Workspace symbols" },

		-- EXTENSIONS
		{ prefix .. "u", "<CMD>Telescope undo<CR>", desc = "[FIND]: Undo tree" },
		{ prefix .. "l", "<CMD>Telescope lazy<CR>", desc = "[FIND]: Lazy plugins" },
		{ prefix .. "n", "<CMD>Telescope noice<CR>", desc = "[FIND]: Noice messages" },
		{ prefix .. "e", pick("symbols", { sources = { "emoji", "nerd" } }), desc = "[FIND]: Emoji / icons" },

		{
			prefix .. "t",
			function()
				if vim.fn.exists(":TodoTelescope") == 2 then
					vim.cmd("TodoTelescope")
				else
					vim.notify("todo-comment.nvim is not installed", vim.log.levels.INFO)
				end
			end,
			desc = "[FIND]: TODO Comments",
		},

		-- DAP
		{ prefix .. "B", "<CMD>Telescope dap list_breakpoints<CR>", desc = "[FIND]: DAP breakpoints" },
		{ prefix .. "v", "<CMD>Telescope dap variables<CR>", desc = "[FIND]: DAP variables" },
		{ prefix .. "F", "<CMD>Telescope dap frames<CR>", desc = "[FIND]: DAP frames" },
	}
end

function M.fff()
	return {
		{ "<leader>ff", fff("find_files"), desc = "[FIND]: Find files ( fff )" },
		{ "<leader><space>", fff("find_files"), desc = "[FIND]: Find files ( fff )" },
		{ "<leader>fp", fff("find_in_git_root"), desc = "[FIND]: Find files in git root (fff)" },
		{ "<leader>fL", fff("live_grep"), desc = "[FIND]: Fuzzy grep (fff)" },
	}
end

return M
