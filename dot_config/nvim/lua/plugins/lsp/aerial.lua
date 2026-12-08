return {
	"stevearc/aerial.nvim",
	cmd = { "AerialClose", "AerialToggle", "AerialOpen", "AerialInfo", "AerialNavToggle" },
	keys = {
		{ "<leader>cs", "<CMD>AerialToggle!<CR>", desc = "Aerial: Toggle Symbol Outline" },
		{ "<leader>cS", "<CMD>AerialNavToggle<CR>", desc = "Aerial: Toggle Symbol Navigator" },
		{ "<leader>fs", "<CMD>Telescope aerial<CR>", desc = "Aerial: Find Symbol" },
	},

	dependencies = {
		"nvim-treesitter/nvim-treesitter",
		"nvim-tree/nvim-web-devicons",
	},
	config = function()
		local aerial = require("aerial")

		aerial.setup({
			backends = { "lsp", "treesitter", "markdown", "asciidoc", "man" },
			layout = {
				max_width = { 40, 0.2 },
				min_width = 30,
				default_direction = "prefer_right",
				placement = "window",
			},
			attach_mode = "global",
			lazy_load = true,
			autojump = true,
			highlight_on_hover = true,
			show_guides = true,
			on_attach = function(bufnr)
				local keymap = vim.keymap.set

				keymap("n", "{", "<CMD>AerialPrev<CR>", { buffer = bufnr, desc = "Aerial: Previous symbol" })
				keymap("n", "}", "<CMD>AerialNext<CR>", { buffer = bufnr, desc = "Aerial: Next symbol" })
			end,
		})

		-- pcall(require("telescope").load_extensions, "aerial")
	end,
}
