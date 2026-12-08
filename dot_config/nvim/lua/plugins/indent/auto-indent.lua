return {
	"vidocqh/auto-indent.nvim",
	event = "VeryLazy",
	opts = {
		---@param lnum: number
		---@return number
		indentexpr = function(lnum)
			return require("nvim-treesitter.indent").get_indent(lnum)
		end,
	},
}

