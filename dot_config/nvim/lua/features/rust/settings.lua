-- Default rust-analyzer setting

local M = {}

---@return table<string, any>
function M.get()
	return {
		["rust-analyzer"] = {
			cargo = {
				allTargets = true,
				autoreload = true,
				buildScripts = { enable = true },
				targetDir = true,
			},
			checkOnSave = true,
			check = {
				command = "clippy",
				extraArgs = { "--no-deps" },
			},
			procMacro = { enable = true },
			imports = {
				granularity = { group = "crate" },
				prefix = "crate",
			},
			completion = {
				callable = { snippets = "fill_arguments" },
				postfix = { enable = true },
			},
			files = {
				excludeDirs = { ".direnv", ".git", "target", "node_modules" },
			},
			inlayHints = {
				closureReturnTypeHints = { enable = "with_block" },
				lifetimeElisionHints = { enable = "skip_trivial" },
			},
		},
	}
end

return M
