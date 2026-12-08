---Pick an image backend for the current terminal.
---`kitty` works in kitty, ghostty, wezterm and other kitty-protocol terminals;
---everything else falls back to ueberzug.
---@return "kitty"|"ueberzug"
local function detect_backend()
	local term = (vim.env.TERM or "") .. (vim.env.TERM_PROGRAM or "")
	if vim.env.KITTY_WINDOW_ID or term:find("kitty") or term:find("ghostty") or term:find("WezTerm") then
		return "kitty"
	end
	return "ueberzug"
end

---@type LazySpec
return {
	"3rd/image.nvim",
	event = "VeryLazy",
	opts = {
		backend = detect_backend(),
		processor = "magick_cli", -- needs the ImageMagick CLI (`magick` / `convert`)
		integrations = {
			markdown = {
				enabled = true,
				clear_in_insert_mode = false,
				download_remote_images = true,
				only_render_image_at_cursor = false,
				filetypes = { "markdown", "vimwiki", "quarto" },
			},
			neorg = { enabled = true, filetypes = { "norg" } },
			html = { enabled = false },
			css = { enabled = false },
		},
		max_width = nil,
		max_height = nil,
		max_width_window_percentage = nil,
		max_height_window_percentage = 50,
		window_overlap_clear_enabled = true,
		window_overlap_clear_ft_ignore = { "cmp_menu", "cmp_docs", "snacks_notif", "scrollview", "scrollview_sign", "" },
		editor_only_render_when_focused = false,
		tmux_show_only_in_active_window = true,
		hijack_file_patterns = { "*.png", "*.jpg", "*.jpeg", "*.gif", "*.webp", "*.avif" },
	},
}
