return {
	"rachartier/tiny-inline-diagnostic.nvim",
	enabled = false,
	event = "LspAttach",
	priority = 1000, -- cần load sớm để chiếm diagnostic
	---@type table
	opts = {
		preset = "modern",
		options = {
			show_source = true,
		},
	},
}
