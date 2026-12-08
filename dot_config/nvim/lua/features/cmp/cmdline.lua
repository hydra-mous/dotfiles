local M = {}

---@module 'blink.cmp'
---@return blink.cmp.CmdlineConfig
function M.setup()
	return {
		-- NOTE: if you also use wilder.nvim for the cmdline, set this to false
		-- (or drop wilder). Two cmdline completion menus will fight each other.
		enabled = true,
		keymap = { preset = "cmdline" },
		sources = function()
			local cmdtype = vim.fn.getcmdtype()
			if cmdtype == ":" then
				return { "cmdline" }
			end
			if cmdtype == "/" or cmdtype == "?" then
				return { "buffer" }
			end
			return {}
		end,
		completion = {
			list = {
				selection = {
					preselect = true,
					auto_insert = true,
				},
			},
			menu = {
				draw = {
					columns = {
						{ "kind_icon" },
						{ "label", gap = 1 },
						{ "source_name" },
					},
				},
			},
			ghost_text = { enabled = true },
		},
	}
end

return M
