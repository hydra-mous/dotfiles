return {
	"folke/todo-comments.nvim",
	-- enable = false,
	lazy = false,
	event = { "BufReadPre", "BufNewFile" },
	dependencies = { "nvim-lua/plenary.nvim" },
	keys = {
		{
			"]t",
			function()
				require("todo-comments").jump_next()
			end,
			desc = "[COMMENT]: Next TODO comment",
		},
		{
			"[t",
			function()
				require("todo-comments").jump_prev()
			end,
			desc = "[COMMENT]: Prev TODO comment",
		},
		{ "<leader>st", "<CMD>TodoTelescope<CR>", desc = "[SEARCH]: TODO comment" },
		{ "<leader>sT", "<CMD>TodoTelescope keywords=TODO,FIX,FIXME<CR>", desc = "[SEARCH]: TODO/FIX/FIXME" },
		{ "<leader>xt", "<CMD>TodoQuickFix<CR>", desc = "Todos to quickfix" },
	},
	---@type TodoOptions
	opts = {
		keywords = {
			FIX = { icon = " ", color = "error", alt = { "FIXME", "BUG", "FIXIT", "ISSUE" } },
			TODO = { icon = " ", color = "info", alt = { "Personal" } },
			HACK = { icon = " ", color = "warning", alt = { "DON SKIP" } },
			WARN = { icon = " ", color = "warning", alt = { "WARNING", "XXX" } },
			PERF = { icon = "", alt = { "OPTIM", "PERFORMANCE", "OPTIMIZE" } },
			NOTE = { icon = "󰎚", color = "hint", alt = { "INFO", "READ", "COLORS", "Custom" } },
			TEST = { icon = "⏲", color = "test", alt = { "TESTING", "PASSED", "FAILED" } },
			FORGETNOT = { icon = " ", color = "hint" },
		},
		gui_style = {
			fg = "BOLD",
			bg = "BOLD",
		},

		highlight = {
			multiline = true,
			multiline_pattern = "^.",
			multiline_context = 10,
			before = "",
			keyword = "wide",
			after = "fg",
			pattern = {
				[[.*<(KEYWORDS)\s*:]], -- default pattern
				[[<!--\s*(KEYWORDS)\s*:.*-->]], -- HTML comments with colon
				[[<!--\s*(KEYWORDS)\s*.*-->]], -- HTML comments without colon
			},
			comments_only = false, -- highlighting outside of comments
		},
		search = {
			command = "rg",
			args = {
				"--color=never",
				"--no-heading",
				"--with-filename",
				"--line-number",
				"--column",
			},
			pattern = [[\b(KEYWORDS)\b]],
		},
	},
	config = function(_, opts)
		local todo_comments = require("todo-comments")

		todo_comments.setup(opts)
	end,
}
