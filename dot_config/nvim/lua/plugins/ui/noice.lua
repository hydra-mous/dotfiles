return {
	"folke/noice.nvim",
	event = "VeryLazy",
	dependencies = {
		"MunifTanjim/nui.nvim",
		{
			"rcarriga/nvim-notify",
			---@type notify.Config
			opts = {
				timeout = 3000,
				stages = "fade",
				render = "wrapped-compact",
				-- avoids the "background colour is transparent" warning
				background_colour = "#000000",
				max_width = function()
					return math.floor(vim.o.columns * 0.4)
				end,
				max_height = function()
					return math.floor(vim.o.lines * 0.4)
				end,
				top_down = true,
			},
		},
	},

	keys = {
		{
			"<leader>nl",
			function()
				require("noice").cmd("last")
			end,
			desc = "[NOICE]: Last message",
		},
		{
			"<leader>nh",
			function()
				require("noice").cmd("history")
			end,
			desc = "[NOICE]: History messages",
		},
		{
			"<leader>ne",
			function()
				require("noice").cmd("errors")
			end,
			desc = "[NOICE]: Error messages",
		},
		{
			"<leader>nd",
			function()
				require("noice").cmd("dismiss")
			end,
			desc = "[NOICE]: Dismiss all messages",
		},
		-- Insert mode is left to blink (<C-f>/<C-b> scroll its documentation window),
		-- so noice only scrolls hover docs in normal/select mode.
		{
			"<c-f>",
			function()
				if not require("noice.lsp").scroll(4) then
					return "<c-f>"
				end
			end,
			expr = true,
			silent = true,
			mode = { "n", "s" },
			desc = "[NOICE]: Scroll LSP document down",
		},
		{
			"<c-b>",
			function()
				if not require("noice.lsp").scroll(-4) then
					return "<c-b>"
				end
			end,
			expr = true,
			silent = true,
			mode = { "n", "s" },
			desc = "[NOICE]: Scroll LSP document up",
		},
	},

	---@type NoiceConfig
	opts = {
		cmdline = {
			enabled = true,
			view = "cmdline_popup",
			format = {
				cmdline = { pattern = "^:", icon = "", lang = "vim" },
				search_down = { kind = "search", pattern = "^/", icon = " ", lang = "regex" },
				search_up = { kind = "search", pattern = "^%?", icon = " ", lang = "regex" },
				filter = { pattern = "^:%s*!", icon = "$", lang = "bash" },
				lua = { pattern = { "^:%s*lua%s+", "^:%s*lua%s*=%s*", "^:%s*=%s*" }, icon = "", lang = "lua" },
				help = { pattern = "^:%s*he?l?p?%s+", icon = "󰋖" },
			},
		},

		messages = {
			enabled = true,
			view = "notify",
			view_warn = "notify",
			view_history = "messages",
			view_search = "virtualtext", -- search count at end of line
		},

		-- Cmdline completion is blink's job (features.cmp.cmdline); noice must not
		-- draw a second menu. Keep wilder.nvim out of the picture as well.
		popupmenu = { enabled = false },

		lsp = {
			override = {
				["vim.lsp.util.convert_input_to_markdown_lines"] = true,
				["vim.lsp.util.stylize_markdown"] = true,
			},
			hover = { enabled = true, silent = true },
			-- Signature help is rendered by blink (signature.enabled = true).
			signature = { enabled = false },
			-- LSP progress is shown by fidget.nvim.
			progress = { enabled = false },
		},

		presets = {
			bottom_search = false,
			command_palette = false, -- only meaningful when noice draws the popupmenu
			long_message_to_split = false,
			inc_rename = false, -- set true only if inc-rename.nvim is installed
			lsp_doc_border = true,
		},

		routes = {
			-- Noisy "file written / yanked / more lines" messages go to the mini view.
			{
				filter = {
					event = "msg_show",
					any = {
						{ find = "%d+L, %d+B" },
						{ find = "; after #%d+" },
						{ find = "; before #%d+" },
						{ find = "%d+ more lines" },
						{ find = "%d+ fewer lines" },
						{ find = "%d+ lines yanked" },
					},
				},
				view = "mini",
			},
			-- Hover on a symbol without docs: don't pop up a notification.
			{
				filter = { event = "notify", find = "No information available" },
				opts = { skip = true },
			},
		},

		views = {
			cmdline_popup = {
				position = { row = 5, col = "50%" },
				size = { width = 60, height = "auto" },
				border = { style = "rounded", padding = { 0, 1 } },
			},
		},
	},
}
