-- lua/plugins/lang/quarto.lua
-- Quarto + Otter – literate programming & notebooks

---@type LazySpec
return {
	"quarto-dev/quarto-nvim",
	ft = { "quarto" },
	dependencies = {
		"jmbuhr/otter.nvim", -- LSP & completion inside code chunks
		"nvim-treesitter/nvim-treesitter",
	},
	keys = {
		-- Preview
		{
			"<leader>jq",
			"<cmd>QuartoPreview<cr>",
			desc = "Preview document",
		},
		{
			"<leader>jQ",
			"<cmd>QuartoClosePreview<cr>",
			desc = "Close preview",
		},

		-- Run cells
		{
			"<leader>jc",
			function()
				require("quarto.runner").run_cell()
			end,
			desc = "Run current cell",
		},
		{
			"<leader>ja",
			function()
				require("quarto.runner").run_above()
			end,
			desc = "Run cell and above",
		},
		{
			"<leader>jb",
			function()
				require("quarto.runner").run_below()
			end,
			desc = "Run cell and below",
		},
		{
			"<leader>jA",
			function()
				require("quarto.runner").run_all()
			end,
			desc = "Run all cells",
		},
	},
	init = function()
		-- Treat .qmd as markdown so treesitter + injections work correctly
		vim.treesitter.language.register("markdown", "quarto")
	end,
	opts = {
		lspFeatures = {
			enabled = true,
			chunks = "curly", -- {r}, {python}, …
			languages = { "r", "python", "julia", "bash", "lua" },
			diagnostics = {
				enabled = true,
				triggers = { "BufWritePost" },
			},
			completion = {
				enabled = true,
			},
		},
		codeRunner = {
			enabled = true,
			default_method = "molten", -- or "iron" if you prefer
			ft_runners = {},
			never_run = { "yaml" },
		},
	},
}
