return {
	"MagicDuck/grug-far.nvim",
	cmd = { "GrugFar", "GrugFarWithin" },
	---@type grug_far.defaultOptions
	opts = {
		enabledEngines = {
			"ripgrep",
			"astgrep",
			"astgrep-rules",
		},
		engine = "ripgrep",
		headerMaxwidth = 80,
		keymaps = {
			swapEngine = { n = "<localleader>e" },
		},
	},

	keys = {
		{
			"<leader>sr",
			function()
				require("grug-far").open()
			end,
			desc = "GrugFar: Search & Replace",
		},
		{
			"<leader>sR",
			function()
				require("grug-far").open({
					prefills = {
						search = vim.fn.expand("<cword>"),
						filesFilter = "*." .. (vim.fn.expand("%:e") ~= "" and vim.fn.expand("%:e") or "*"),
					},
				})
			end,
			desc = "GrugFar: Word under cursor",
		},
		{
			"<leader>sf",
			function()
				require("grug-far").open({
					prefills = { paths = vim.fn.expand("%") },
				})
			end,
			desc = "GrugFar: Current file only",
		},

		-- Visual mode
		{
			"<leader>sr",
			function()
				require("grug-far").open({ visual = true })
			end,
			mode = "v",
			desc = "GrugFar: visual selection",
		},
	},
}
