--  ██████╗ ██████╗ ███╗   ██╗███████╗ ██████╗ ██████╗ ███╗   ███╗
-- ██╔════╝██╔═══██╗████╗  ██║██╔════╝██╔═══██╗██╔══██╗████╗ ████║
-- ██║     ██║   ██║██╔██╗ ██║█████╗  ██║   ██║██████╔╝██╔████╔██║
-- ██║     ██║   ██║██║╚██╗██║██╔══╝  ██║   ██║██╔══██╗██║╚██╔╝██║
-- ╚██████╗╚██████╔╝██║ ╚████║██║     ╚██████╔╝██║  ██║██║ ╚═╝ ██║
--  ╚═════╝ ╚═════╝ ╚═╝  ╚═══╝╚═╝      ╚═════╝ ╚═╝  ╚═╝╚═╝     ╚═╝

return {
	"stevearc/conform.nvim",
	lazy = false,
	event = { "BufWritePre", "BufReadPre", "BufNewFile" },
	cmd = "ConformInfo",
	keys = {
		{
			"<leader>cf",
			function()
				require("conform").format({ async = true, lsp_format = "fallback" })
			end,
			mode = { "n", "x" },
			desc = "Format buffer",
		},
	},
	config = function()
		local conform = require("conform")

		conform.setup({
			formatters_by_ft = {
				sh = { "shfmt" },
				bash = { "shfmt" },
				lua = { "stylua" },
				python = { "ruff_format", "ruff_fix" },
				rust = { "rustfmt" },
				sql = { "sqruff" },
				php = { "mago_format" },
				graphql = { "prettierd", "prettier" },
				json = { "prettierd", "prettier" },
				markdown = { "rumdl", "markdownfmt", "prettierd", "prettier" },
				yaml = { "yamlfmt", "yamlfix", "prettierd", "prettier" },
				toml = { "taplo" },
				xml = { "xmlformatter" },
				justfile = { "just" },
				dockerfile = { "dockerfmt" },
				html = { "prettierd", "prettier" },
				css = { "prettierd", "prettier" },
				javascriptreact = { "biome", "prettierd", "prettier" },
				typescript = { "biome", "prettierd", "prettier" },
				typescriptreact = { "biome", "prettierd", "prettier" },
				javascript = { "biome", "prettierd", "prettier" },
				["*"] = { "codespell" },
				["_"] = { "trim_whitespace", "trim_newlines" },
			},
			default_format_opts = {
				lsp_format = "fallback",
			},
			format_on_save = function(bufnr)
				-- Skip formatting on autosave; only format on manual :w
				if vim.g.autosave_in_progress then
					return
				end
				return { timeout_ms = 1000, lsp_format = "fallback" }
			end,
			format_after_save = nil,
			notify_on_error = true,
		})
	end,
}
