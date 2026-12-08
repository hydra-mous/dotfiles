local M = {}

M.PREFIX = "<leader>R"

---@type { [1]: string, [2]: string|string[], [3]: string, [4]?: boolean }[]
local maps = {
	{ "r", "runnables", "Runnables" },
	{ "l", "runnables", "Rerun last runnable", true },
	{ "t", "testables", "Testables" },
	{ "T", "testables", "Rerun last test", true },
	{ "d", "debuggables", "Debuggables" },
	{ "D", "debuggables", "Rerun last debug", true },
	{ "a", "codeAction", "Code action (grouped)" },
	{ "h", { "hover", "actions" }, "Hover actions" },
	{ "e", "explainError", "Explain error" },
	{ "E", "renderDiagnostic", "Render diagnostic" },
	{ "m", "expandMacro", "Expand macro" },
	{ "c", "openCargo", "Open Cargo.toml" },
	{ "p", "parentModule", "Parent module" },
	{ "j", "joinLines", "Join lines" },
	{ "s", "ssr", "Structural search/replace" },
	{ "g", "crateGraph", "Crate graph" },
	{ "w", "reloadWorkspace", "Reload workspace" },
	{ "R", "rebuildProcMacros", "Rebuild proc macros" },
	{ "S", "syntaxTree", "Syntax tree" },
	{ "f", "flyCheck", "Run flycheck" },
	{ "o", "openDocs", "Open docs.rs" },
}

---@param bufnr integer
function M.attach(bufnr)
	for _, m in ipairs(maps) do
		local key, args, desc, bang = m[1], m[2], m[3], m[4]
		vim.keymap.set("n", M.PREFIX .. key, function()
			---@type table
			local cmd = { bang = bang or nil }
			if type(args) == "string" then
				cmd[1] = args
			else
				vim.list_extend(cmd, args)
			end
			vim.cmd.RustLsp(cmd)
		end, { buffer = bufnr, desc = "Rust: " .. desc })
	end

	local ok, wk = pcall(require, "which-key")
	if ok then
		wk.add({ { M.PREFIX, group = "Rust", buffer = bufnr } })
	end
end

return M
