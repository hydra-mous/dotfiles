return {
	"zeioth/garbage-day.nvim",
	event = "VeryLazy",
	dependencies = {
		"neovim/nvim-lspconfig",
	},
	opts = {
		aggressive_mode = false,
		grace_period = 60 * 15,
		wakeup_delay = 0,
		notifications = false,
		retries = 3,
		timeout = 1000,
		excluded_lsp_clients = {
			"copilot",
			"null-ls",
			"efm",
			"eslint",
		},
	},
}
