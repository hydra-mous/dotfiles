---@type LazySpec
return {
	"michaelb/sniprun",
	branch = "master",
	build = "sh install.sh", -- compiles the Rust core (needs cargo); use `sh install.sh 1` for a prebuilt binary
	cmd = { "SnipRun", "SnipInfo", "SnipReset", "SnipClose", "SnipLive" },
	keys = {
		{ "<leader>rs", "<Plug>SnipRun", mode = { "n", "v" }, remap = true, desc = "[RUN]: sniprun line/selection" },
		{ "<leader>ro", "<Plug>SnipRunOperator", remap = true, desc = "[RUN]: sniprun operator" },
		{ "<leader>rS", "<Plug>SnipReset", remap = true, desc = "[RUN]: sniprun reset" },
		{ "<leader>rc", "<Plug>SnipClose", remap = true, desc = "[RUN]: sniprun clear output" },
		{ "<leader>ri", "<Plug>SnipInfo", remap = true, desc = "[RUN]: sniprun info" },
		{ "<leader>rl", "<Plug>SnipLive", remap = true, desc = "[RUN]: sniprun live mode" },
	},
	opts = {
		selected_interpreters = {},
		repl_enable = {},
		repl_disable = {},
		interpreter_options = {},
		display = { "VirtualTextOk", "LongTempFloatingWindow" },
		show_no_output = { "Classic", "TempFloatingWindow" },
		display_options = {
			terminal_scrollback = vim.o.scrollback,
			terminal_line_number = false,
			terminal_signcolumn = false,
			terminal_position = "vertical",
			terminal_width = 45,
			notification_timeout = 5,
		},
		live_mode_toggle = "off",
		inline_messages = false,
		borders = "single",
	},
	config = function(_, opts)
		require("sniprun").setup(opts)
	end,
}
