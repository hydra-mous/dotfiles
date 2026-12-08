local M = {}

---@module 'blink.cmp'
---@return blink.cmp.SignatureConfig
function M.setup()
	return {
		enabled = true,
		trigger = {
			enabled = true,
			show_on_keyword = true,
			show_on_trigger_character = true,
			show_on_insert = false,
			show_on_insert_on_trigger_character = true,
		},
		window = {
			border = "rounded",
			treesitter_highlighting = true,
			show_documentation = true,
		},
	}
end

return M
