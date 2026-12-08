local M = {}

---Build the codelldb adapter from the mason install (nil if missing).
---@return table|nil adapter
function M.adapter()
	local root = vim.fn.stdpath("data") .. "/mason/packages/codelldb/extension"
	local sysname = vim.uv.os_uname().sysname
	local ext = sysname == "Darwin" and ".dylib" or (sysname == "Windows_NT" and ".dll" or ".so")
	local adapter_path = root .. "/adapter/codelldb"
	local liblldb_path = root .. "/lldb/lib/liblldb" .. ext

	if vim.fn.executable(adapter_path) == 0 then
		return nil
	end
	return require("rustaceanvim.config").get_codelldb_adapter(adapter_path, liblldb_path)
end

return M
