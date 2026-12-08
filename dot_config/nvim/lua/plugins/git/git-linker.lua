---@type LazySpec
return {
	"linrongbin16/gitlinker.nvim",
	cmd = "GitLink",
	opts = {},
	keys = {
		{ "<leader>gy", "<cmd>GitLink<cr>", mode = { "n", "x" }, desc = "[GIT]: Copy permalink" },
		{ "<leader>gY", "<cmd>GitLink!<cr>", mode = { "n", "x" }, desc = "[GIT]: Open permalink in browser" },
		{ "<leader>gB", "<cmd>GitLink blame<cr>", mode = { "n", "x" }, desc = "[GIT]: Copy blame link" },
	},
}
