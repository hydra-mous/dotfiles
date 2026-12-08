---@type LazySpec
return {
	"MeanderingProgrammer/render-markdown.nvim",
	ft = { "markdown" },
	dependencies = {
		"nvim-treesitter/nvim-treesitter", -- needs `markdown` + `markdown_inline` parsers
		"nvim-tree/nvim-web-devicons",
	},
	---@module 'render-markdown'
	---@type render.md.UserConfig
	opts = {
		enabled      = true,
		render_modes = { "n", "c", "t" },
		preset       = "obsidian",
		file_types   = { "markdown" },
		completion   = { blink = { enabled = true } },
		heading      = { sign = false, atx = false },
		code         = { sign = false, style = "full", border = "thin" },
		checkbox     = { enabled = true },
		latex        = { enabled = false },
	},
	keys = {
		{ "<leader>nm", "<cmd>RenderMarkdown toggle<cr>", ft = "markdown", desc = "Render markdown: toggle" },
	},
}
