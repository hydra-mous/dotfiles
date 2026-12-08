return {
	{
		"windwp/nvim-ts-autotag",
		event = { "BufReadPre", "BufNewFile" },
		dependencies = { "nvim-treesitter/nvim-treesitter" },
		config = function()
			require("nvim-ts-autotag").setup({
				---@type nvim-ts-autotag.Opts
				opts = {
					enable_rename = true,
					enable_close = true,
					enable_close_on_slash = true,
				},
			})
		end,
	},
}
