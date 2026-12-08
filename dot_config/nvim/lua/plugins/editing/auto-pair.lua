---@type LazySpec
return {
	"windwp/nvim-autopairs",
	event = "InsertEnter",
	opts = {
		check_ts = true,
		ts_config = {
			lua = { "string" },
			javascript = { "template_string" },
			java = false,
		},
		disable_filetype = { "TelescopePrompt", "snacks_picker_input", "oil", "vim" },
		ignored_next_char = [=[[%w%%%'%[%"%.%`%$]]=],
		enable_check_bracket_line = true,
		fast_wrap = {
			map = "<M-e>",
			chars = { "{", "[", "(", '"', "'" },
			pattern = [=[[%'%"%>%]%)%}%,]]=],
			end_key = "$",
			keys = "qwertyuiopzxcvbnmasdfghjkl",
			check_comma = true,
			highlight = "Search",
			highlight_grey = "Comment",
		},
	},
	config = function(_, opts)
		local npairs = require("nvim-autopairs")
		local Rule = require("nvim-autopairs.rule")
		local cond = require("nvim-autopairs.conds")

		npairs.setup(opts)
		for _, rule in ipairs(npairs.get_rules("'")) do
			rule.not_filetypes = { "rust", "lisp", "scheme" }
		end
		npairs.add_rule(Rule("<", ">", { "rust", "cpp" }):with_pair(cond.before_regex("%w")):with_move(cond.done()))

		vim.keymap.set("n", "<leader>ep", function()
			if npairs.state.disabled then
				npairs.enable()
				vim.notify("[Editing]: Autopairs enabled")
			else
				npairs.disable()
				vim.notify("[Editing]: Autopairs disabled")
			end
		end, { desc = "[Editing]: Toggle autopairs" })
	end,
}


