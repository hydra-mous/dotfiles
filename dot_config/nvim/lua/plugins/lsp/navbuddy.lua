return {
	"SmiteshP/nvim-navbuddy",
	cmd = "Navbuddy",
	keys = { { "<leader>cn", "<cmd>Navbuddy<cr>", desc = "Navbuddy" } },
	dependencies = { "SmiteshP/nvim-navic", "MunifTanjim/nui.nvim" },
	opts = {
		window = { border = "rounded" },
		lsp = { auto_attach = true },
	},
}
