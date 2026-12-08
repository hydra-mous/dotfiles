-- lua/plugins/lsp/navbuddy.lua
---@type LazySpec
return {
	"SmiteshP/nvim-navbuddy",
	dependencies = {
		"SmiteshP/nvim-navic",
		"MunifTanjim/nui.nvim",
	},
	opts = {
		lsp = { auto_attach = true },
		window = {
			border = "rounded",
			size = "60%",
		},
	},
	keys = {
		{
			"<leader>cn",
			function()
				require("navbuddy").open()
			end,
			desc = "Navbuddy",
		},
	},
}
