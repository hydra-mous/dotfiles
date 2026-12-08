local M = {}

---@module 'blink.cmp'
---@return blink.cmp.KeymapConfig
function M.setup()
	return {
		preset        = "none",

		["<C-Space>"] = { "show", "show_documentation", "hide_documentation" },
		["<C-e>"]     = { "hide", "fallback" },
		["<CR>"]      = { "accept", "fallback" },
		["<C-y>"]     = { "select_and_accept", "fallback" },

		-- snippet jump
		["<Tab>"]     = { "select_next", "snippet_forward", "fallback" },
		["<S-Tab>"]   = { "select_prev", "snippet_backward", "fallback" },

		["<C-n>"]     = { "select_next", "fallback_to_mappings" },
		["<C-p>"]     = { "select_prev", "fallback_to_mappings" },
		["<Down>"]    = { "select_next", "fallback" },
		["<Up>"]      = { "select_prev", "fallback" },

		["<C-b>"]     = { "scroll_documentation_up", "fallback" },
		["<C-f>"]     = { "scroll_documentation_down", "fallback" },
		["<C-k>"]     = { "show_signature", "hide_signature", "fallback" },
	}
end
return M
