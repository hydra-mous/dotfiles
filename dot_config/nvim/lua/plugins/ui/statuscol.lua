return {
	"luukvbaal/statuscol.nvim",
	event = { "BufReadPre", "BufNewFile" },
	config = function()
		local builtin = require("statuscol.builtin")
		require("statuscol").setup({
			relculright = true,
			ft_ignore = {
				"help",
				"vim",
				"alpha",
				"dashboard",
				"neo-tree",
				"Trouble",
				"lazy",
				"mason",
				"notify",
				"toggleterm",
				"lazyterm",
			},
			segments = {
				-- Fold column (clickable)
				{ text = { builtin.foldfunc }, click = "v:lua.ScFa" },
				-- Diagnostic signs
				{
					sign = {
						namespace = { "diagnostic/signs" },
						maxwidth = 2,
						auto = true,
					},
					click = "v:lua.ScSa",
				},
				-- Line number
				{
					text = { builtin.lnumfunc, " " },
					click = "v:lua.ScLa",
				},
				-- Các sign khác (gitsigns, breakpoint...)
				{
					sign = {
						name = { ".*" },
						maxwidth = 2,
						colwidth = 1,
						auto = true,
						wrap = true,
					},
					click = "v:lua.ScSa",
				},
			},
		})
	end,
}
