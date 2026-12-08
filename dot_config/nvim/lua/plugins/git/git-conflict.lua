---@type LazySpec
return {
	"akinsho/git-conflict.nvim",
	version = "*",
	event = { "BufReadPre", "BufNewFile" },
	opts = {
		default_mappings = false,
		disable_diagnostics = true,
		list_opener = "copen",
	},
	keys = {
		{ "<leader>gxo", "<cmd>GitConflictChooseOurs<cr>", desc = "[GIT]: Conflict: choose ours" },
		{ "<leader>gxt", "<cmd>GitConflictChooseTheirs<cr>", desc = "[GIT]: Conflict: choose theirs" },
		{ "<leader>gxb", "<cmd>GitConflictChooseBoth<cr>", desc = "[GIT]: Conflict: choose both" },
		{ "<leader>gx0", "<cmd>GitConflictChooseNone<cr>", desc = "[GIT]: Conflict: choose none" },
		{ "<leader>gxq", "<cmd>GitConflictListQf<cr>", desc = "[GIT]: Conflicts to quickfix" },
		{ "]x", "<cmd>GitConflictNextConflict<cr>", desc = "[GIT]: Next conflict" },
		{ "[x", "<cmd>GitConflictPrevConflict<cr>", desc = "[GIT]: Previous conflict" },
	},
}
