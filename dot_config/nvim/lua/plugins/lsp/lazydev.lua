return {
	"folke/lazydev.nvim",
	ft = "lua",
	opts = {
		library = {
			{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
			{ path = "lazy.nvim", words = { "LazySpec", "LazyPluginSpec" } },
		},
		integrations = {
			lspconfig = true, -- fix workspace lua_ls (Neovim 0.11+)
			cmp = true, -- source cho nvim-cmp
			coq = false,
		},
	},
}
