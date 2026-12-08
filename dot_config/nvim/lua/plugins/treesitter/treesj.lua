---@type LazySpec
return {
	"Wansmer/treesj",
	dependencies = { "nvim-treesitter/nvim-treesitter" },
	keys = {
		{ "<leader>cj", "<cmd>TSJToggle<cr>", desc = "Split/join toggle" },
		{ "<leader>cJ", "<cmd>TSJJoin<cr>", desc = "Join node" },
	},
	opts = {
		use_default_keymaps = false,
		max_join_length = 150,
		notify = false,
	},
}
