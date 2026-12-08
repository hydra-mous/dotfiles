local M = {}
---@module 'blink.cmp'
---@return blink.cmp.AppearanceConfig
function M.setup()
	return {
		highlight_ns = vim.api.nvim_create_namespace("blink_cmp"),
		use_nvim_cmp_as_default = false,
		nerd_font_variant = "mono",
		kind_icons = {
			Text = "󰉿",
			Method = "",
			Function = "󰊕",
			Constructor = "󰒓",

			Field = "󰜢",
			Variable = "󰆦",
			Property = "󰖷",

			Class = "",
			Interface = "",
			Struct = "",
			Module = "󰅩",

			Unit = "󰪚",
			Value = "󰦨",
			Enum = "",
			EnumMember = "",

			Keyword = "󰻾",
			Constant = "",

			Snippet = "󱄽",
			Color = "󰏘",
			File = "󰈔",
			Reference = "󰬲",
			Folder = "󰉋",
			Event = "󱐋",
			Operator = "󰪚",
			TypeParameter = "󰬛",
		},
	}
end
return M
