local M = {}

---@return table opts for crates.nvim
function M.opts()
	return {
		-- In-process LSP: completion arrives through the nvim-cmp `nvim_lsp`
		-- source, so no separate cmp `crates` source is needed (avoids duplicates).
		lsp = {
			enabled = true,
			actions = true,
			completion = true,
			hover = true,
		},
		completion = {
			cmp = { enabled = false },
			crates = { enabled = true, max_results = 8, min_chars = 3 },
		},
		popup = { border = "rounded", autofocus = true },
		smart_insert = true,
		insert_closing_quote = true,
	}
end

---Attach Cargo.toml keymaps to a buffer.
---@param bufnr integer
function M.attach(bufnr)
	local crates = require("crates")

	---@param mode string|string[]
	---@param key string
	---@param fn function
	---@param desc string
	local function map(mode, key, fn, desc)
		local PREFIX = "<leader>Rc"
		vim.keymap.set(mode, PREFIX .. key, fn, { buffer = bufnr, desc = "Crates: " .. desc })
	end

	map("n", "v", crates.show_versions_popup,                "Versions")
	map("n", "f", crates.show_features_popup,                "Features")
	map("n", "d", crates.show_dependencies_popup,            "Dependencies")
	map("n", "u", crates.update_crate,                       "Update crate")
	map("v", "u", crates.update_crates,                      "Update selected")
	map("n", "U", crates.upgrade_crate,                      "Upgrade crate")
	map("v", "U", crates.upgrade_crates,                     "Upgrade selected")
	map("n", "a", crates.update_all_crates,                  "Update all")
	map("n", "A", crates.upgrade_all_crates,                 "Upgrade all")
	map("n", "e", crates.expand_plain_crate_to_inline_table, "Expand to inline table")
	map("n", "x", crates.extract_crate_into_table,           "Extract into table")
	map("n", "H", crates.open_homepage,                      "Homepage")
	map("n", "R", crates.open_repository,                    "Repository")
	map("n", "D", crates.open_documentation,                 "Docs")
	map("n", "C", crates.open_crates_io,                     "crates.io")
	map("n", "t", crates.toggle,                             "Toggle virtual text")

	local ok, wk = pcall(require, "which-key")
	if ok then
		wk.add({ { "<leader>Rc", group = "Rust Crates", buffer = bufnr } })
	end
end

return M
