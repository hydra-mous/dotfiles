---@type LazySpec
return {
	"kdheepak/lazygit.nvim",
	cmd = {
		"LazyGit",
		"LazyGitConfig",
		"LazyGitCurrentFile",
		"LazyGitFilter",
		"LazyGitFilterCurrentFile",
	},
	dependencies = { "nvim-lua/plenary.nvim" },
	init = function()
		vim.g.lazygit_floating_window_scaling_factor = 0.9
		vim.g.lazygit_floating_window_border_chars = { "╭", "─", "╮", "│", "╯", "─", "╰", "│" }
	end,
	keys = {
		{ "<leader>gl", "<cmd>LazyGit<cr>", desc = "[GIT]: LazyGit" },
		{ "<leader>gL", "<cmd>LazyGitCurrentFile<cr>", desc = "[GIT]: LazyGit (current file's repo)" },
		{ "<leader>gz", "<cmd>LazyGitFilterCurrentFile<cr>", desc = "[GIT]: LazyGit log (current file)" },
	},
}
