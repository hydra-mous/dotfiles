---@type vim.lsp.Config
return {
	settings = {
		Lua = {
			runtime = { version = "LuaJIT" },
			completion = {
				callSnippet = "Replace",
				keywordSnippet = "Replace",
			},
			workspace = { checkThirdParty = false },
			hint = {
				enable = true,
				setType = false,
				paramType = true,
				paramName = "Disable",
				semicolon = "Disable",
			},
			format = { enable = false },
			telemetry = { enable = false },
			doc = { privateName = { "^_" } },
		},
	},
}
