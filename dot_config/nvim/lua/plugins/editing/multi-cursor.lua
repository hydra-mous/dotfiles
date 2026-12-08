---Highlight cho con trỏ phụ; chạy lại mỗi khi đổi colorscheme.
local function set_highlights()
	vim.api.nvim_set_hl(0, "MultiCursorCursor", { reverse = true })
	vim.api.nvim_set_hl(0, "MultiCursorVisual", { link = "Visual" })
	vim.api.nvim_set_hl(0, "MultiCursorSign", { link = "SignColumn" })
	vim.api.nvim_set_hl(0, "MultiCursorMatchPreview", { link = "Search" })
	vim.api.nvim_set_hl(0, "MultiCursorDisabledCursor", { reverse = true })
	vim.api.nvim_set_hl(0, "MultiCursorDisabledVisual", { link = "Visual" })
	vim.api.nvim_set_hl(0, "MultiCursorDisabledSign", { link = "SignColumn" })
end

---Gắn keymap (luôn có `desc` để which-key hiển thị).
---@param mode string|string[]
---@param lhs string
---@param rhs string|function
---@param desc string
local function map(mode, lhs, rhs, desc)
	vim.keymap.set(mode, lhs, rhs, { desc = desc })
end

---Phím dùng khi đang có nhiều con trỏ (tự gỡ khi chỉ còn một con trỏ).
---@param mc table
local function layer_keymaps(mc)
	mc.addKeymapLayer(function(set)
		set({ "n", "x" }, "<left>", mc.prevCursor, { desc = "Con trỏ trước" })
		set({ "n", "x" }, "<right>", mc.nextCursor, { desc = "Con trỏ sau" })
		set({ "n", "x" }, "<leader>x", mc.deleteCursor, { desc = "Xóa con trỏ này" })
		set("n", "<esc>", function()
			if not mc.cursorsEnabled() then
				mc.enableCursors()
			else
				mc.clearCursors()
			end
		end, { desc = "Bật lại / xóa các con trỏ" })
	end)
end

---@type LazySpec
return {
	{
		"jake-stewart/multicursor.nvim",
		enabled = false,
		branch = "1.0",
		event = "VeryLazy",
		config = function()
			local mc = require("multicursor-nvim")
			mc.setup()

			set_highlights()
			vim.api.nvim_create_autocmd("ColorScheme", {
				group = vim.api.nvim_create_augroup("multicursor_highlights", { clear = true }),
				callback = set_highlights,
			})

			-- Thêm con trỏ theo dòng
			map({ "n", "x" }, "<A-j>", function()
				mc.lineAddCursor(1)
			end, "Thêm con trỏ xuống dòng dưới")
			map({ "n", "x" }, "<A-k>", function()
				mc.lineAddCursor(-1)
			end, "Thêm con trỏ lên dòng trên")
			map({ "n", "x" }, "<A-J>", function()
				mc.lineSkipCursor(1)
			end, "Bỏ qua dòng dưới")
			map({ "n", "x" }, "<A-K>", function()
				mc.lineSkipCursor(-1)
			end, "Bỏ qua dòng trên")

			-- Thêm con trỏ theo từ/vùng đang chọn (giống Ctrl+D trong VS Code)
			map({ "n", "x" }, "<A-n>", function()
				mc.matchAddCursor(1)
			end, "Thêm con trỏ ở kết quả khớp kế")
			map({ "n", "x" }, "<A-N>", function()
				mc.matchAddCursor(-1)
			end, "Thêm con trỏ ở kết quả khớp trước")
			map({ "n", "x" }, "<A-s>", function()
				mc.matchSkipCursor(1)
			end, "Bỏ qua kết quả khớp kế")
			map({ "n", "x" }, "<A-S>", function()
				mc.matchSkipCursor(-1)
			end, "Bỏ qua kết quả khớp trước")
			map({ "n", "x" }, "<A-a>", mc.matchAllAddCursors, "Con trỏ ở TẤT CẢ kết quả khớp")

			-- Bật/tắt một con trỏ tại vị trí hiện tại + chuột
			map({ "n", "x" }, "<C-q>", mc.toggleCursor, "Bật/tắt con trỏ tại đây")
			map("n", "<C-leftmouse>", mc.handleMouse, "Thêm con trỏ bằng chuột")
			map("n", "<C-leftdrag>", mc.handleMouseDrag, "Kéo chuột thêm con trỏ")
			map("n", "<C-leftrelease>", mc.handleMouseRelease, "Thả chuột")

			-- Visual mode
			map("x", "I", mc.insertVisual, "Insert ở đầu mỗi dòng đã chọn")
			map("x", "A", mc.appendVisual, "Append ở cuối mỗi dòng đã chọn")
			map("x", "<leader>Ms", mc.splitCursors, "Tách vùng chọn theo regex")
			map("x", "<leader>Mm", mc.matchCursors, "Con trỏ theo regex trong vùng chọn")
			map("x", "<leader>Mt", function()
				mc.transposeCursors(1)
			end, "Hoán đổi nội dung giữa các con trỏ")
			map("x", "<leader>MT", function()
				mc.transposeCursors(-1)
			end, "Hoán đổi ngược")

			-- Khác
			map("n", "<leader>Ma", mc.alignCursors, "Căn thẳng hàng các con trỏ")
			map("n", "<leader>Mv", mc.restoreCursors, "Khôi phục các con trỏ trước đó")

			layer_keymaps(mc)
		end,
	},
}
