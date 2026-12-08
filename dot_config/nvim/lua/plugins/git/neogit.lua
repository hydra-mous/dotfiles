---@type LazySpec
return {
	"NeogitOrg/neogit",
	cmd = "Neogit",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"sindrets/diffview.nvim",
		"nvim-telescope/telescope.nvim",
	},
	keys = {
		{ "<leader>gg", "<cmd>Neogit<cr>", desc = "[GIT]: Neogit status" },
		{ "<leader>gm", "<cmd>Neogit commit<cr>", desc = "[GIT]: Commit (Neogit)" },
		{ "<leader>gp", "<cmd>Neogit pull<cr>", desc = "[GIT]: Pull (Neogit)" },
		{ "<leader>gP", "<cmd>Neogit push<cr>", desc = "[GIT]: Push (Neogit)" },
	},
	opts = {
		kind = "tab",
		graph_style = "unicode",
		integrations = { diffview = true, telescope = true },
		disable_hint = true,
	},
}
