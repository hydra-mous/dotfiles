return {
	{
		"nvzone/showkeys",
		event = "VeryLazy",
		lazy = false,

		config = function()
			require("showkeys").setup({
				timeout = 3,
				maxkeys = 4,
				show_count = true,
				position = "bottom-right",
				win_opts = {
					border = "rounded",
				},
			})

			vim.schedule(function()
				pcall(vim.cmd, "ShowkeysToggle")
			end)
		end,
	},
}
