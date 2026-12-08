return {
	"mrcjkb/rustaceanvim",
	version = "^9", -- giữ nếu :Lazy không báo lỗi, không thì kiểm tra README
	lazy = false,
	dependencies = { "saghen/blink.cmp" },
	init = function()
		require("features.rust").setup()
	end,
}
