return {
	------------------------------------------------------------------
	-- hlslens (search lens + feed marks cho scrollbar)
	------------------------------------------------------------------
	{
		"kevinhwang91/nvim-hlslens",
		event = "VeryLazy",
		keys = {
			{
				"n",
				[[<cmd>execute('normal! ' . v:count1 . 'n')<cr><cmd>lua require('hlslens').start()<cr>]],
				desc = "Next search",
			},
			{
				"N",
				[[<cmd>execute('normal! ' . v:count1 . 'N')<cr><cmd>lua require('hlslens').start()<cr>]],
				desc = "Prev search",
			},
			{
				"*",
				[[*<cmd>lua require('hlslens').start()<cr>]],
				desc = "Search word forward",
			},
			{
				"#",
				[[#<cmd>lua require('hlslens').start()<cr>]],
				desc = "Search word backward",
			},
			{
				"g*",
				[[g*<cmd>lua require('hlslens').start()<cr>]],
				desc = "Search word forward (partial)",
			},
			{
				"g#",
				[[g#<cmd>lua require('hlslens').start()<cr>]],
				desc = "Search word backward (partial)",
			},
		},
		opts = {
			calm_down = true, -- tắt highlight khi di chuyển cursor
			nearest_only = false,
			nearest_float_when = "auto",
		},
	},
}
