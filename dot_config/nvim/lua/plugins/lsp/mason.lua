-- Servers are NOT listed here: mason-lspconfig reads them from features/lsp/servers/
-- (one file per server). Only non-LSP tools are listed below.
---@type string[]
local tools = {
	-- formatters (conform)
	"stylua",
	"shfmt",
	"ruff",
	"prettierd",
	"taplo",
	"clang-format",
	-- linters (nvim-lint)
	"shellcheck",
	"eslint_d",
}

---@type LazySpec
return {
	{
		"mason-org/mason.nvim",
		cmd = { "Mason", "MasonInstall", "MasonUpdate" },
		keys = { { "<leader>cm", "<cmd>Mason<cr>", desc = "Mason" } },
		---@type MasonSettings
		opts = {
			ui = { border = "rounded" },
			registries = {
				"github:mason-org/mason-registry",
			},
		},
	},
	{
		"mason-org/mason-lspconfig.nvim",
		dependencies = { "mason-org/mason.nvim", "neovim/nvim-lspconfig" },
		event = { "BufReadPre", "BufNewFile" },
		---@return MasonLspconfigSettings
		opts = function()
			return {
				ensure_installed = require("features.lsp.servers").mason_names(),
				automatic_enable = false, -- features/lsp/init.lua enables the servers
			}
		end,
	},
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		dependencies = { "mason-org/mason.nvim" },
		event = "VeryLazy",
		opts = { ensure_installed = tools },
	},
}
