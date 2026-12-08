local M = {}

---@param code integer
---@return string
local function glyph(code)
	return vim.fn.nr2char(code)
end

function M.setup()
	local severity = vim.diagnostic.severity

	vim.diagnostic.config({
		virtual_text = false,
		virtual_lines = false,
		underline = true,
		update_in_insert = false,
		severity_sort = true,
		signs = {
			text = {
				[severity.ERROR] = glyph(0xF015A),
				[severity.WARN] = glyph(0xF0026),
				[severity.INFO] = glyph(0xF02FD),
				[severity.HINT] = glyph(0xF0335),
			},
		},
		float = {
			border = "rounded",
			source = true,
			header = "",
			prefix = "",
		},
		jump = {
			float = true,
		},
	})

	vim.keymap.set("n", "<leader>cd", vim.diagnostic.open_float, { desc = "[Diagnostic]: Line diagnostic" })
	vim.keymap.set("n", "<leader>ud", function()
		vim.diagnostic.enable(not vim.diagnostic.is_enabled())
	end, { desc = "[Diagnostic]: Toggle diagnostic" })
end

return M
