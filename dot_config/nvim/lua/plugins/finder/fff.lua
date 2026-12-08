-- lua/plugins/finder/fff.lua
-- Thin spec: options and keymaps live in lua/features/finder/.
-- Requires Neovim 0.10+; the build step downloads a prebuilt binary or builds with rustup.

---@type LazySpec
return {
	"dmtrKovalenko/fff.nvim",
	build = function()
		-- Rebuild manually from the lazy UI with `gb` on the plugin if needed.
		require("fff.download").download_or_build_binary()
	end,
	-- The plugin initializes itself lazily, so no extra lazy-loading is needed.
	lazy = false,

	---@return LazyKeysSpec[]
	keys = function()
		return require("features.finder.keymaps").fff()
	end,

	---@return table
	opts = function()
		return require("features.finder.fff").opts()
	end,

	---@param _ LazyPlugin
	---@param opts table
	config = function(_, opts)
		require("fff").setup(opts)
	end,
}
