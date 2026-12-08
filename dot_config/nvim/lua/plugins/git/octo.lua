---@type LazySpec
return {
	"pwntester/octo.nvim",
	cmd = "Octo",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"nvim-telescope/telescope.nvim",
		"nvim-tree/nvim-web-devicons",
	},
	-- Requires the GitHub CLI: `gh auth login`
	init = function()
		-- Let render-markdown / treesitter treat octo buffers as markdown
		vim.treesitter.language.register("markdown", "octo")
	end,
	keys = {
		{ "<leader>gop", "<cmd>Octo pr list<cr>",           desc = "[Github]: PR list" },
		{ "<leader>goP", "<cmd>Octo pr create<cr>",         desc = "[Github]: Create PR" },
		{ "<leader>goc", "<cmd>Octo pr checkout<cr>",       desc = "[Github]: Checkout PR" },
		{ "<leader>goi", "<cmd>Octo issue list<cr>",        desc = "[Github]: Issue list" },
		{ "<leader>goI", "<cmd>Octo issue create<cr>",      desc = "[Github]: Create issue" },
		{ "<leader>gos", ":Octo search ",                   desc = "[Github]: Search" },
		{ "<leader>gor", "<cmd>Octo review start<cr>",      desc = "[Github]: Start review" },
		{ "<leader>goR", "<cmd>Octo review submit<cr>",     desc = "[Github]: Submit review" },
		{ "<leader>gon", "<cmd>Octo notification list<cr>", desc = "[Github]: Notifications" },
		{ "<leader>goa", "<cmd>Octo actions<cr>",           desc = "[Github]: Actions" },
	},
	opts = {
		picker = "telescope",
		enable_builtin = true,
	},
}
