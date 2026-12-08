
return {
	"kylechui/nvim-surround",
	version = "*",
	event = "VeryLazy",
	dependencies = {
		"nvim-treesitter/nvim-treesitter-textobjects",
	},
	keys = {
		{ "sa", "<Plug>(nvim-surround-normal)",     mode = "n", remap = true, desc = "Surround: add (motion)" },
		{ "sw", "<Plug>(nvim-surround-normal)iw",   mode = "n", remap = true, desc = "Surround: add word" },
		{ "sW", "<Plug>(nvim-surround-normal)iW",   mode = "n", remap = true, desc = "Surround: add WORD" },
		{ "ss", "<Plug>(nvim-surround-normal-cur)", mode = "n", remap = true, desc = "Surround: add around line" },
		{ "sa", "<Plug>(nvim-surround-visual)",     mode = "x", remap = true, desc = "Surround: add (selection)" },
		{ "sd", "<Plug>(nvim-surround-delete)",     mode = "n", remap = true, desc = "Surround: delete" },
		{ "sc", "<Plug>(nvim-surround-change)",     mode = "n", remap = true, desc = "Surround: change" },
		-- { "s?", show_cheatsheet,                    mode = "n", desc = "Surround: cheat sheet" },

	},

	init = function()
		vim.g.nvim_surround_no_normal_mappings = true
		vim.g.nvim_surround_no_visual_mappings = true
		vim.keymap.set({ "n", "x" }, "s", "<Nop>")
	end,

	config = function()
		local surround_config = require("nvim-surround.config")

		---@type user_options
		require("nvim-surround").setup({
			surrounds = {
				-- Markdown link: [text](url)
				["L"] = {
					add = function()
						local url = surround_config.get_input("URL: ")
						return { { "[" }, { "](" .. (url or "") .. ")" } }
					end,
					find = "%b[]%b()",
					delete = "^(%[)().-(%]%b())()$",
					change = {
						target = "^()()%b[]%((.-)()%)$",
						replacement = function()
							local url = surround_config.get_input("URL: ")
							return { { "" }, { url or "" } }
						end,
					},
				},
				-- Lua long string: [[text]]
				["m"] = {
					add = { "[[", "]]" },
					find = "%[%[.-%]%]",
					delete = "^(%[%[)().-(%]%])()$",
				},
				["$"] = {
					add = { "${", "}" },
					find = "$%b{}",
					delete = "^(..)().-(.)()$",
					label = "${…}",
				},
			},
			aliases = {
				["a"] = ">",
				["b"] = ")",
				["B"] = "}",
				["r"] = "]",
				["q"] = { '"', "'", "`" },
				["s"] = { "}", "]", ")", ">", '"', "'", "`" },
			},
			move_cursor = "begin",
			indent_lines = function(start, stop)
				local b = vim.bo
				-- Only re-indent the selection if a formatter is set up already
				if
					start < stop and (b.equalprg ~= "" or b.indentexpr ~= "" or b.cindent or b.smartindent or b.lisp)
				then
					vim.cmd(string.format("silent normal! %dG=%dG", start, stop))
					require("nvim-surround.cache").set_callback("")
				end
			end,
		})
	end,
}
