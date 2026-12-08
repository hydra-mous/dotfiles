---@type LazySpec
return {
	"rafcamlet/nvim-luapad",
	cmd = { "Luapad", "LuaRun" },
	keys = {
		{ "<leader>vl", "<cmd>Luapad<cr>", desc = "[DEV]: luapad (live lua scratch)" },
		{ "<leader>vL", "<cmd>LuaRun<cr>", desc = "[DEV]: run current buffer as lua" },
	},
	opts = {
		count_limit = 150000,
		error_indicator = true,
		eval_on_change = true,
		split_orientation = "horizontal",
		wipe = true,
		error_highlight = "WarningMsg",
		print_highlight = "Comment",
		on_init = function()
			vim.notify("Luapad started", vim.log.levels.INFO)
		end,
	},
}
