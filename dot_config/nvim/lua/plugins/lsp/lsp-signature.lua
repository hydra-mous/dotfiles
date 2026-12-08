-- lua/plugins/lsp/signature.lua
return {
	"ray-x/lsp_signature.nvim",
	event = "InsertEnter",
	opts = {
		bind = true,
		doc_lines = 8,
		max_height = 12,
		max_width = 80,
		wrap = true,

		floating_window = true,
		floating_window_above_cur_line = true,
		floating_window_off_x = 1,
		floating_window_off_y = 0,

		close_timeout = 4000,
		fix_pos = false,
		hint_enable = true, -- virtual text hint
		hint_prefix = "󰏪 ",
		hint_scheme = "String",
		hint_inline = function()
			return false
		end,

		hi_parameter = "LspSignatureActiveParameter",
		handler_opts = {
			border = "rounded",
		},

		always_trigger = false,
		auto_close_after = nil,
		extra_trigger_chars = {},
		zindex = 200,

		padding = "",
		transparency = nil, -- 0–100, nil = opaque
		shadow_blend = 36,
		shadow_guibg = "Black",
		timer_interval = 200,
		toggle_key = nil, -- ví dụ: "<C-k>"
		toggle_key_flip_floatwin_setting = false,
		select_signature_key = nil, -- ví dụ: "<M-n>"
		move_cursor_key = nil,
	},
}
