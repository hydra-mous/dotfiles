return {
	"brianhuster/treesitter-endwise.nvim",
	event = "InsertEnter",
	dependencies = { "nvim-treesitter/nvim-treesitter" },
	init = function()
		-- Languages the plugin supports; parsers are already in ensure_installed
		-- (ruby/elixir/fish/julia are skipped, add them if you ever need them)
		vim.g.treesitter_endwise_filetypes = { "lua", "vim", "bash", "sh" }
	end,
}
