---@type LazySpec
return {
	"isakbm/gitgraph.nvim",
	dependencies = { "sindrets/diffview.nvim" },
	opts = {
		git_cmd = "git",
		hooks = {
			---@param commit { hash: string }
			on_select_commit = function(commit)
				vim.cmd("DiffviewOpen " .. commit.hash .. "^!")
			end,
			---@param from { hash: string }
			---@param to { hash: string }
			on_select_range_commit = function(from, to)
				vim.cmd("DiffviewOpen " .. from.hash .. "~1.." .. to.hash)
			end,
		},
	},
	keys = {
		{
			"<leader>gG",
			function()
				require("gitgraph").draw({}, { all = true, max_count = 5000 })
			end,
			desc = "[GIT]: Commit graph",
		},
	},
}
