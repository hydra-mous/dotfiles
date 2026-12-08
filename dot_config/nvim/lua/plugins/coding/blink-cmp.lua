return {
	"saghen/blink.cmp",
	version = "1.*",
	dependencies = {
		"L3MON4D3/LuaSnip",
		"moyiz/blink-emoji.nvim",
		"Kaiser-Yang/blink-cmp-git",
		"mikavilpas/blink-ripgrep.nvim",
		"ribru17/blink-cmp-spell",
		"saghen/blink.compat",
		"nvim-lua/plenary.nvim",
	},
	opts_extend = { "sources.default" },
	---@return blink.cmp.Config
	opts = function()
		return require("features.cmp").opts()
	end,

	config = function(_, opts)
		require("features.cmp").setup(opts)
	end,
}
