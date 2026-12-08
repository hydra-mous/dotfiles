return {
	"shellRaining/hlchunk.nvim",
	event = { "BufReadPre", "BufNewFile" },
	opts = {
		chunk = {
			enable = true,
			priority = 15,
			notify = false,
			style = {
				{ fg = "#61AFEF" },
				{ fg = "#E06C75" },
			},
			use_treesitter = true,
			chars = {
				horizontal_line = "─",
				vertical_line = "│",
				left_top = "╭",
				left_bottom = "╰",
				right_arrow = ">",
			},
			text_object = "ic",
			max_file_size = 1024 * 1024,
			error_sign = true,
			straight = false,

			duration = 200,
			delay = 100,
		},

		indent = {
			enable = true,
			chars = { "⁙" },
		},

		blank = {
			enable = true,
			priority = 9,
			chars = { "⁙" },
		},
		line_num = {
			style = "#806d9c",
			priority = 10,
			use_treesitter = true,
		},
	},

	config = function(_, opts)
		require("hlchunk").setup(opts)
	end,
}
