return {
	"danymat/neogen",
	cmd = "Neogen",
	dependencies = { "nvim-treesitter/nvim-treesitter" },
	keys = {
		{
			"<leader>cn",
			function()
				require("neogen").generate()
			end,
			desc = "[NEOGEN]: Generate document comment",
		},
		{
			"<leader>cnf",
			function()
				require("neogen").generate({ type = "func" })
			end,
			desc = "[NEOGEN]: Document comment - function",
		},
		{
			"<leader>cnt",
			function()
				require("neogen").generate({ type = "type" })
			end,
			desc = "[NEOGEN]: Document comment - type/class",
		},
	},
	opts = {
		snippet_engine = "luasnip",
		languages = {
			lua = { template = { annotation_convention = "emmylua" } },
		},
	},
}
