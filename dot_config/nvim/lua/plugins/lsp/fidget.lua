return {
	"j-hui/fidget.nvim",
	lazy = false,
	event = "LspAttach",
	opts = {
		progress = {
			poll_rate = 0,
			suppress_on_insert = true,
			ignore_done_already = true,
			ignore_empty_message = true,
			display = {
				render_limit = 8,
				done_ttl = 2,
				done_icon = "✔",
				done_style = "Constant",
				progress_ttl = math.huge,
				progress_icon = { pattern = "dots", period = 1 },
				progress_style = "WarningMsg",
				group_style = "Title",
				icon_style = "Question",
				priority = 30,
				skip_history = true,
				-- format_message = require("fidget.progress.display").default_format_message,
				overrides = {
					rust_analyzer = { name = "rust-analyzer" },
					-- lua_ls = { name = "lua-ls" },
				},
			},

			lsp = {
				progress_ringbuf_size = 0,
				log_handler = false,
			},
		},
		notification = {
			poll_rate = 10,
			filter = vim.log.levels.INFO,
			history_size = 64,
			override_vim_notify = false, -- true nếu muốn fidget thay vim.notify
			window = {
				normal_hl = "Comment",
				winblend = 0,
				border = "rounded",
				zindex = 45,
				max_width = 0, -- 0 = auto
				max_height = 0,
				x_padding = 1,
				y_padding = 0,
				align = "bottom", -- "top" | "bottom"
				relative = "editor",
			},
		},

		logger = {
			level = vim.log.levels.WARN,
		},
	},
}
