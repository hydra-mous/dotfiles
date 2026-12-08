---@type LazySpec
return {
	"polarmutex/git-worktree.nvim",
	dependencies = { "nvim-lua/plenary.nvim", "nvim-telescope/telescope.nvim" },
	keys = {
		{
			"<leader>gw",
			function()
				pcall(require("telescope").load_extension, "git_worktree")
				vim.cmd("Telescope git_worktree")
			end,
			desc = "[GIT]: Worktrees (switch / delete)",
		},
		{
			"<leader>gW",
			function()
				pcall(require("telescope").load_extension, "git_worktree")
				vim.cmd("Telescope git_worktree create_git_worktree")
			end,
			desc = "[GIT]: Create worktree",
		},
	},
}
