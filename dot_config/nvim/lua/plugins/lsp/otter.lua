-- lua/plugins/lsp/otter.lua
return {
	"jmbuhr/otter.nvim",
	dependencies = {
		"nvim-treesitter/nvim-treesitter",
	},
	ft = { "markdown", "quarto", "org", "rmd", "norg" },
	opts = {
		lsp = {
			-- khi nào cập nhật diagnostics
			-- nhanh hơn: { "BufWritePost", "InsertLeave", "TextChanged" }
			diagnostic_update_events = { "BufWritePost" },

			root_dir = function(_, bufnr)
				return vim.fs.root(bufnr or 0, {
					".git",
					"_quarto.yml",
					"package.json",
					"pyproject.toml",
				}) or vim.fn.getcwd(0)
			end,
		},

		buffers = {
			set_filetype = true, -- cần để LSP attach đúng
			write_to_disk = false, -- true nếu linter cần file thật (rust-analyzer…)

			-- preambles / postambles theo ngôn ngữ (optional)
			-- preambles = {
			--   python = { "from __future__ import annotations" },
			-- },
			-- postambles = {},
			-- ignore_pattern = {
			--   python = "^(%s*[%%!].*)", -- bỏ cell magic jupyter
			-- },
		},

		handle_leading_whitespace = true,
		extensions = {
			-- map thêm nếu cần: ["bash"] = "sh",
		},
		debug = false,
		verbose = {
			no_code_found = false,
		},
	},

	keys = {
		{
			"<leader>oa",
			function()
				require("otter").activate()
			end,
			desc = "Otter activate",
		},
		{
			"<leader>od",
			function()
				require("otter").deactivate()
			end,
			desc = "Otter deactivate",
		},
	},
}
