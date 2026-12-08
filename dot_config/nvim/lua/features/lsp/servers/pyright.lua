---@type vim.lsp.Config
return {
	settings = {
		python = {
			analysis = {
				autoSearchPaths = true,
				useLibraryCodeForTypes = true,
				diagnosticMode = "openFilesOnly",
				typeCheckingMode = "standard",
				inlayHints = { variableTypes = true, functionReturnTypes = true },
			},
		},
	},
}
