local util = require("config.linting.util")

---@type linting.Config
return {
	debounce_ms = 200,
	events = { "BufReadPost", "BufWritePost", "InsertLeave" },
	linters_by_ft = {
		sh = { "shellcheck" },
		bash = { "shellcheck" },
		python = { "ruff" },
		javascript = { "eslint_d" },
		javascriptreact = { "eslint_d" },
		typescript = { "eslint_d" },
		typescriptreact = { "eslint_d" },
		css = { "stylelint" },
		scss = { "stylelint" },
		markdown = { "markdownlint-cli2" },
		yaml = { "yamllint", "actionlint" },
		dockerfile = { "hadolint" },
		go = { "golangcilint" },
	},
	conditions = {
		eslint_d = function(ctx)
			return util.has_upward(ctx, {
				"eslint.config.js", "eslint.config.mjs", "eslint.config.cjs", "eslint.config.ts",
				".eslintrc", ".eslintrc.js", ".eslintrc.cjs", ".eslintrc.json", ".eslintrc.yaml",
				".eslintrc.yml",
			})
		end,
		stylelint = function(ctx)
			return util.has_upward(ctx, {
				".stylelintrc", ".stylelintrc.json", ".stylelintrc.js", ".stylelintrc.yaml",
				"stylelint.config.js", "stylelint.config.mjs", "stylelint.config.cjs",
			})
		end,
		actionlint = function(ctx)
			return ctx.filename:find("/%.github/workflows/") ~= nil
		end,
	},

	customize = function(lint)
		local shellcheck = lint.linters.shellcheck
		if shellcheck and not vim.list_contains(shellcheck.args or {}, "-x") then
			table.insert(shellcheck.args, 1, "-x") -- theo dõi các file được `source`
		end
	end,
}
