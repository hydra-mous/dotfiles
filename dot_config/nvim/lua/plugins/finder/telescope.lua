-- lua/plugins/finder/telescope.lua
-- Thin spec: options, keymaps and extension loading live in lua/features/finder/.

---@type LazySpec
return {
	"nvim-telescope/telescope.nvim",
	cmd = "Telescope",
	dependencies = {
		"nvim-lua/plenary.nvim",
		{
			"nvim-telescope/telescope-fzf-native.nvim",
			build = "make",
			cond = function()
				return vim.fn.executable("make") == 1
			end,
		},
		"nvim-telescope/telescope-ui-select.nvim",
		"nvim-telescope/telescope-live-grep-args.nvim",
		"debugloop/telescope-undo.nvim", -- undo tree with diff preview
		"nvim-telescope/telescope-symbols.nvim", -- emoji / nerd-font symbols
		"tsakirist/telescope-lazy.nvim", -- browse installed lazy.nvim plugins
		{ "nvim-telescope/telescope-dap.nvim", dependencies = { "mfussenegger/nvim-dap" } },
	},

	---@return LazyKeysSpec[]
	keys = function()
		return require("features.finder.keymaps").telescope()
	end,

	---@return table
	opts = function()
		return require("features.finder").opts()
	end,

	---@param _ LazyPlugin
	---@param opts table
	config = function(_, opts)
		require("features.finder").setup(opts)
	end,
}
