return {
	{
		"folke/tokyonight.nvim",
		lazy = false,
		priority = 1000,
		name = "tokyonight",

		---@type tokyonight.Config
		opts = {
			style = "moon",
			light_style = "day",
			terminal_colors = true,
			day_brightness = 0.2,
			lualine_bold = true,
		},
	},
}
