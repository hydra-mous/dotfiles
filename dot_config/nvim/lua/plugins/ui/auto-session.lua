return {
	"rmagatti/auto-session",
	lazy = false,
	dependencies = {
		"nvim-telescope/telescope.nvim",
	},
	enabled = false,
	keys = {
		{ "<leader>qs", "<cmd>SessionRestore<cr>", desc = "Restore session" },
		{ "<leader>qS", "<cmd>SessionSave<cr>", desc = "Save session" },
		{ "<leader>qd", "<cmd>SessionDelete<cr>", desc = "Delete session" },
		{ "<leader>qf", "<cmd>Telescope session-lens search_session<cr>", desc = "Find session" },
	},

	config = function()
		local session = require("auto-session")

		session.setup({
			enabled = true,
			auto_save = true,
			auto_create = true,
			auto_restore = false,
			root_dir = vim.fn.stdpath("data") .. "/sessions/",
			suppressed_dirs = { "~/", "~/Projects", "~/Downloads", "/" },
			log_level = "error",

			session_lens = {
				load_on_setup = true,
				previewer = "summary",
				theme_conf = { border = true },
			},
		})

		local present_telescope, telescope = pcall(require, "telescope")
		if present_telescope then
			pcall(telescope.load_extension, "session-lens")
		end
	end,
}
