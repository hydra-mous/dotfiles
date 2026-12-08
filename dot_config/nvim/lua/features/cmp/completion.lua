local M = {}

---@module 'blink.cmp'
---@return blink.cmp.CompletionConfig
function M.setup()
	return {
		keyword = { range = "prefix" },
		trigger = {
			prefetch_on_insert = true,
			-- Don't pop the menu up the moment insert mode starts.
			show_on_insert = false,
			show_in_snippet = true,
			show_on_backspace = false,
			show_on_keyword = true,
			show_on_trigger_character = true,
		},
		list = {
			max_items = 30,
			-- Nothing is selected until you move in the menu, so <CR> inserts a
			-- newline normally and only accepts an item you chose (<C-n>/<C-p>).
			selection = {
				preselect = false,
				auto_insert = false,
			},
			cycle = {
				from_bottom = true,
				from_top = true,
			},
		},
		menu = {
			border = "rounded",
			scrollbar = false,
            auto_show = true,
			draw = {
				treesitter = { "lsp" },
				columns = {
					{ "kind_icon" },
					{ "label", "label_description", gap = 1 },
					{ "source_name" },
				},
			},
		},
		documentation = {
			auto_show = true,
			auto_show_delay_ms = 100,
			window = { border = "rounded", max_width = 80 },
		},
		-- Shows a preview of the item you selected.
		ghost_text = { enabled = true },
	}
end

return M
