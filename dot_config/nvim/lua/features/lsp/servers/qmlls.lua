-- qmlls ships with Qt (not in mason). Quickshell: run `touch .qmlls.ini` in the shell
-- config folder so qmlls can resolve the Quickshell imports.

---Find the qmlls executable.
---@return string
local function find_cmd()
	for _, exe in ipairs({ "qmlls6", "qmlls", "/usr/lib/qt6/bin/qmlls" }) do
		if vim.fn.executable(exe) == 1 then
			return exe
		end
	end
	return "qmlls"
end

---@type vim.lsp.Config
return {
	cmd = { find_cmd(), "-E" }, -- -E: use QML import paths from the environment (remove if your qmlls rejects it)
	filetypes = { "qml" }, -- only "qml": the lspconfig default also lists the unknown "qmljs" filetype
	root_markers = { ".qmlls.ini", "shell.qml", ".git" },
}
