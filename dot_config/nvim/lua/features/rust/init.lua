local M = {}

---@return table|nil
local function capabilities()
	local ok, blink = pcall(require, "blink.cmp")
	return ok and blink.get_lsp_capabilities() or nil
end

---@param _client vim.lsp.Client
---@param bufnr integer
local function on_attach(_client, bufnr)
	require("features.rust.keymaps").attach(bufnr)
	vim.lsp.inlay_hint.enable(true, { bufnr = bufnr })
	vim.lsp.codelens.enable(true, { bufnr = bufnr })
end

---Chạy từ lazy `init`. Dùng function để mọi thứ được tính lúc plugin khởi tạo.
function M.setup()
	vim.g.rustaceanvim = function()
		return {
			tools = {
				float_win_config = { border = "rounded", auto_focus = false },
				code_actions = { ui_select_fallback = true },
			},
			server = {
				capabilities = capabilities(),
				default_settings = require("features.rust.settings").get(),
				on_attach = on_attach,
			},
			dap = {
				autoload_configurations = true,
				adapter = require("features.rust.dap").adapter(),
			},
		}
	end
end

return M
