return {
	"L3MON4D3/LuaSnip",
	version = "v2.*",
	build = "make install_jsregexp",
	lazy = true,
	dependencies = { "rafamadriz/friendly-snippets" },
	opts = {
		history = true,
		delete_check_events = "TextChanged",
	},

	config = function(_, opts)
		local luasnip = require("luasnip")
		local loader = require("luasnip.loaders.from_vscode")

		luasnip.setup(opts)

		loader.lazy_load()
		loader.lazy_load({ paths = { vim.fn.stdpath("config") .. "/snippets" } })
	end,
}
