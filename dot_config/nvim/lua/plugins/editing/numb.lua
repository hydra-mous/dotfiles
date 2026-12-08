-- ███╗   ██╗██╗   ██╗███╗   ███╗██████╗ 
-- ████╗  ██║██║   ██║████╗ ████║██╔══██╗
-- ██╔██╗ ██║██║   ██║██╔████╔██║██████╔╝
-- ██║╚██╗██║██║   ██║██║╚██╔╝██║██╔══██╗
-- ██║ ╚████║╚██████╔╝██║ ╚═╝ ██║██████╔╝
-- ╚═╝  ╚═══╝ ╚═════╝ ╚═╝     ╚═╝╚═════╝ 




return {
	{
		"nacro90/numb.nvim",
		event = "CmdlineEnter",
		opts = {
			show_numbers = true,
			show_cursorline = true,
			hide_relativenumbers = true,
			number_only = false,
			centered_peeking = true,
			range_peek = true,
			disable_for_buftype = {},
			disable_for_filetype = {},
			peek_style = "window",
			float = { height = 0.4, position = "auto" },
		},
	},
}
