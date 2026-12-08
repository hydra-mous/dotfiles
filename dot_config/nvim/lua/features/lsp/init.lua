local M = {}

---Configure and enable all language servers (Neovim 0.11+ native API).
---@return nil
function M.setup()
	require("features.lsp.diagnostics").setup()
	require("features.lsp.keymaps").setup()

	-- Applied to every server
	vim.lsp.config("*", { capabilities = require("features.lsp.capabilities").get() })

	vim.lsp.enable(require("features.lsp.servers").load())
end

return M
