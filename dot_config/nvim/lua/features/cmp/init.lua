local M = {}

local disabled_filetypes = {
	"oil",
	"TelescopePrompt",
	"DressingInput",
	"snacks_input",
	"snacks_picker_input",
}

---@module 'blink.cmp'
---@return blink.cmp.Config
function M.opts()
	return {
		enabled = function()
			if vim.bo.buftype == "prompt" or vim.b.completion == false then
				return false
			end

			if vim.tbl_contains(disabled_filetypes, vim.bo.filetype) then
				return false
			end

			-- Never complete inside .env files (keeps secrets out of the menu).
			if vim.fn.expand("%:t"):match("^%.env") then
				return false
			end
			return true
		end,

		appearance = require("features.cmp.appearance").setup(),
		keymap = require("features.cmp.keymaps").setup(),
		completion = require("features.cmp.completion").setup(),
		signature = require("features.cmp.signature").setup(),
		sources = require("features.cmp.sources").setup(),
		cmdline = require("features.cmp.cmdline").setup(),
		snippets = { preset = "luasnip" },
		fuzzy = {
			implementation = "prefer_rust_with_warning",
			sorts = { "exact", "score", "sort_text" },
		},
	}
end

---@param opts? blink.cmp.Config
function M.setup(opts)
	local ok, blink = pcall(require, "blink.cmp")
	if not ok then
		return
	end

	blink.setup(opts or M.opts())
end

return M
