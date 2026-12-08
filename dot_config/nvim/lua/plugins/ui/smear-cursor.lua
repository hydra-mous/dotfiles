return {
	"sphamba/smear-cursor.nvim",
	event = "VeryLazy",

	---@type SmearCursor.Config
	opts = {
		-- Khi nào smear
		smear_between_buffers = true,
		smear_between_neighbor_lines = true,
		smear_horizontally = true,
		smear_vertically = true,
		smear_diagonally = true,
		smear_to_cmd = true,
		smear_insert_mode = true,

		-- Khoảng cách tối thiểu mới smear (0 = luôn)
		min_horizontal_distance_smear = 0,
		min_vertical_distance_smear = 0,

		-- Scroll
		scroll_buffer_space = true,

		-- Font hỗ trợ block unicode → mượt hơn
		legacy_computing_symbols_support = false,

		-- Cursor bar trong insert
		vertical_bar_cursor = false,
		vertical_bar_cursor_insert_mode = true,

		-- Tốc độ animation (0 = chậm, 1 = tức thì)
		stiffness = 0.6, -- đầu smear
		trailing_stiffness = 0.4, -- đuôi (nếu có trong version)
	},
}
