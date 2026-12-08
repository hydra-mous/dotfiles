return {
	{
		"b0o/SchemaStore.nvim",
		lazy = true,
		version = false,
	},
	{
		"neovim/nvim-lspconfig",
		event = { "BufReadPre", "BufNewFile" },
		dependencies = {
			"mason-org/mason.nvim",
			"mason-org/mason-lspconfig.nvim",
			"b0o/SchemaStore.nvim",
            "saghen/blink.cmp"
		},
		config = function()
		    require("features.lsp").setup()	
		end,
	},
}
