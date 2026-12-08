-- lua/plugins/lsp/endhints.lua
return {
	"chrisgrieser/nvim-lsp-endhints",
	event = "LspAttach",
	opts = {
		autoEnableHints = true, -- tự bật inlay hints khi LSP attach

		icons = {
			type = "󰜁 ",
			parameter = "󰏪 ",
			offspec = " ",
			unknown = " ",
		},

		label = {
			truncateAtChars = 20,
			padding = 1,
			marginLeft = 0,
			sameKindSeparator = ", ",
		},

		extmark = {
			priority = 50,
		},

		-- hintFormatFunc = nil, -- custom format nếu cần
	},
}
