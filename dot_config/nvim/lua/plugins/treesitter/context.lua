---@type LazySpec
return {
	"nvim-treesitter/nvim-treesitter-context",
	event = { "BufReadPost", "BufNewFile" },
	dependencies = { "nvim-treesitter/nvim-treesitter" },
	---@type TSContext.UserConfig
	opts = {
		enable = true,
		max_lines = 3,
		min_window_height = 20,
		multiline_threshold = 1,
		trim_scope = "outer",
		mode = "cursor",
		separator = "─",
	},
	config = function(_, opts)
		require("treesitter-context").setup(opts)

		---Link context highlights to the active colorscheme.
		local function set_highlights()
			vim.api.nvim_set_hl(0, "TreesitterContext", { link = "NormalFloat" })
			vim.api.nvim_set_hl(0, "TreesitterContextLineNumber", { link = "LineNr" })
			vim.api.nvim_set_hl(0, "TreesitterContextSeparator", { link = "FloatBorder" })
		end

		set_highlights()
		vim.api.nvim_create_autocmd("ColorScheme", {
			group = vim.api.nvim_create_augroup("ts_context_hl", { clear = true }),
			callback = set_highlights,
		})
	end,
	keys = {
		{
			"<leader>ut",
			function()
				require("treesitter-context").toggle()
			end,
			desc = "Toggle treesitter context",
		},
		{
			"[x",
			function()
				require("treesitter-context").go_to_context(vim.v.count1)
			end,
			desc = "Jump to context",
		},
	},
}
