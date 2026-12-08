---@type LazySpec
return {
	"sindrets/diffview.nvim",
	cmd = {
		"DiffviewOpen",
		"DiffviewClose",
		"DiffviewFileHistory",
		"DiffviewToggleFiles",
		"DiffviewFocusFiles",
		"DiffviewRefresh",
	},
	keys = {
		{ "<leader>gd", "<cmd>DiffviewOpen<cr>", desc = "[GIT]: Diff view (working tree)" },
		{ "<leader>gD", "<cmd>DiffviewClose<cr>", desc = "[GIT]: Close diff view" },
		{ "<leader>gf", "<cmd>DiffviewFileHistory %<cr>", desc = "[GIT]: File history (current file)" },
		{ "<leader>gf", ":'<,'>DiffviewFileHistory<cr>", mode = "x", desc = "[GIT]: History of selected lines" },
		{ "<leader>gF", "<cmd>DiffviewFileHistory<cr>", desc = "[GIT]: Branch history" },
	},
	opts = {
		enhanced_diff_hl = true,
		view = { merge_tool = { layout = "diff3_mixed" } },
		file_panel = { listing_style = "tree" },
	},
}
