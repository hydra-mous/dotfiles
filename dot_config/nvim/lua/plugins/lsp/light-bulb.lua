-- lua/plugins/lsp/lightbulb.lua
return {
	"kosayoda/nvim-lightbulb",
	event = "LspAttach",
	opts = {
		priority = 10,
		hide_in_unfocused_buffer = true,
		link_highlights = true,

		-- Chỉ hiện với kind bạn muốn (nil = mọi action)
		-- action_kinds = { "quickfix", "refactor", "refactor.rewrite" },

		-- Bỏ qua một số LSP
		ignore = {
			-- "null-ls",
			-- "copilot",
		},

		sign = {
			enabled = true,
			text = "💡", -- hoặc "󰌶" (Nerd Font)
			hl = "LightBulbSign",
		},

		virtual_text = {
			enabled = false, -- true nếu thích text cuối dòng
			text = "💡",
			pos = "eol", -- "eol" | "overlay" | "right_align"
			hl = "LightBulbVirtualText",
			hl_mode = "replace",
		},

		float = {
			enabled = false,
			text = "💡",
			hl = "LightBulbFloatWin",
			win_opts = {
				-- border = "rounded",
			},
		},

		status_text = {
			enabled = false,
			text = "💡",
			text_unavailable = "",
		},

		number = {
			enabled = false,
			hl = "LightBulbNumber",
		},

		line = {
			enabled = false,
			hl = "LightBulbLine",
		},

		autocmd = {
			enabled = true,
			updatetime = 200, -- ms (càng nhỏ càng nhạy, tốn hơn một chút)
			events = { "CursorHold", "CursorHoldI" },
			pattern = { "*" },
		},
	},
}
