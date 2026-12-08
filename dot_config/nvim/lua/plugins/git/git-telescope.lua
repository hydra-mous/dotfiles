-- Adds git pickers to the existing telescope spec (specs with the same name are merged)
---@type LazySpec
return {
	"nvim-telescope/telescope.nvim",
	optional = true,
	keys = {
		{
			"<leader>gs",
			function()
				require("telescope.builtin").git_status()
			end,
			desc = "[GIT]: Status (picker)",
		},
		{
			"<leader>gb",
			function()
				require("telescope.builtin").git_branches()
			end,
			desc = "[GIT]: Branches",
		},
		{
			"<leader>gc",
			function()
				require("telescope.builtin").git_commits()
			end,
			desc = "[GIT]: Commits",
		},
		{
			"<leader>gC",
			function()
				require("telescope.builtin").git_bcommits()
			end,
			desc = "[GIT]: Commits (current file)",
		},
		{
			"<leader>gS",
			function()
				require("telescope.builtin").git_stash()
			end,
			desc = "[GIT]: Stash",
		},
	},
}
