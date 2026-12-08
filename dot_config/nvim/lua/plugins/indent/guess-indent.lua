return {
	"nmac427/guess-indent.nvim",
	enabled = false,
	event = { "BufReadPost", "BufNewFile" },
	opts = {
		auto_cmd = true,
		override_editorconfig = false,
		filetype_exclude = {
			"netrw",
			"tutor",
			"oil",
			"neo-tree",
			"NvimTree",
		},
		buftype_exclude = {
			"help",
			"nofile",
			"terminal",
			"prompt",
			"quickfix",
		},
	},
}
