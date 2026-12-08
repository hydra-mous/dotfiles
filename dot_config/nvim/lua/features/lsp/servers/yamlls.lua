---@type vim.lsp.Config
return {
	settings = {
		redhat = { telemetry = { enabled = false } },
		yaml = {
			keyOrdering = false,
			validate = true,
			format = { enable = true },
			-- schemastore.nvim supplies the schemas, so disable the built-in fetch
			schemaStore = { enable = false, url = "" },
			schemas = require("schemastore").yaml.schemas(),
		},
	},
}
