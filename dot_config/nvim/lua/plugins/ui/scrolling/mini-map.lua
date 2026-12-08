-- lua/plugins/ui/minimap.lua
---@type LazySpec
return {
	"echasnovski/mini.map",
	version = false, -- hoặc "*" / branch stable
	event = "VeryLazy",
	opts = function()
		local map = require("mini.map")
		return {
			integrations = {
				map.gen_integration.builtin_search(),
				map.gen_integration.diagnostic({
					error = "DiagnosticError",
					warn = "DiagnosticWarn",
					info = "DiagnosticInfo",
					hint = "DiagnosticHint",
				}),
				map.gen_integration.diff(), -- gitsigns / vim.diff
				-- map.gen_integration.gitsigns(), -- nếu có sẵn trong version
			},
			symbols = {
				encode = map.gen_encode_symbols.dot("4x2"),
				-- encode = map.gen_encode_symbols.block("2x1"),
				scroll_line = "█",
				scroll_view = "┃",
			},
			window = {
				focusable = false,
				side = "right",
				show_integration_count = true,
				width = 12,
				winblend = 15,
				zindex = 10,
			},
		}
	end,
	keys = {
		{
			"<leader>mm",
			function()
				require("mini.map").toggle()
			end,
			desc = "Minimap toggle",
		},
		{
			"<leader>mo",
			function()
				require("mini.map").open()
			end,
			desc = "Minimap open",
		},
		{
			"<leader>mc",
			function()
				require("mini.map").close()
			end,
			desc = "Minimap close",
		},
		{
			"<leader>mf",
			function()
				require("mini.map").toggle_focus()
			end,
			desc = "Minimap focus",
		},
	},
	config = function(_, opts)
		require("mini.map").setup(opts)
		-- Không auto-open: tránh chen scrollbar + alpha
		-- Muốn auto với file code:
		-- vim.api.nvim_create_autocmd("BufEnter", {
		--   callback = function()
		--     if vim.bo.buftype == "" and vim.bo.filetype ~= "" then
		--       require("mini.map").open()
		--     end
		--   end,
		-- })
	end,
}
