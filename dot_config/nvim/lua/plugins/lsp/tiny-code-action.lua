return {
	"rachartier/tiny-code-action.nvim",
	event = "LspAttach",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"nvim-telescope/telescope.nvim",
	},

	keys = {
		{
			mode = { "n", "x" },
			"<leader>ca",
			function()
				require("tiny-code-action").code_action()
			end,
			{ noremap = true, silent = true },
		},
	},

	config = function()
		require("tiny-code-action").setup({
			backend = "delta",
			picker = {
				"telescope",
				opts = {
					hotkeys = true,
					auto_preview = true,
					auto_accept = false,
				},
			},
		})
	end,
}
