local hints = {
	includeInlayParameterNameHints = "literals",
	includeInlayParameterNameHintsWhenArgumentMatchesName = false,
	includeInlayFunctionParameterTypeHints = true,
	includeInlayVariableTypeHints = false,
	includeInlayPropertyDeclarationTypeHints = true,
	includeInlayFunctionLikeReturnTypeHints = true,
	includeInlayEnumMemberValueHints = true,
}

---@type vim.lsp.Config
return {
	settings = {
		typescript = { inlayHints = hints, updateImportsOnFileMove = { enabled = "always" } },
		javascript = { inlayHints = hints, updateImportsOnFileMove = { enabled = "always" } },
		completions = { completeFunctionCalls = true },
	},
	-- formatting is done by conform (prettier), not by tsserver
	on_init = function(client)
		client.server_capabilities.documentFormattingProvider = false
		client.server_capabilities.documentRangeFormattingProvider = false
	end,
}
