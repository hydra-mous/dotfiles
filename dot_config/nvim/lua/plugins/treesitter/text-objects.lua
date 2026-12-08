---@type LazySpec
return {
	"nvim-treesitter/nvim-treesitter-textobjects",
	branch = "main",
	event = "VeryLazy",
	dependencies = { "nvim-treesitter/nvim-treesitter" },
	config = function()
		require("nvim-treesitter-textobjects").setup({
			select = { lookahead = true },
			move = { set_jumps = true },
		})

		local select = require("nvim-treesitter-textobjects.select")
		local move = require("nvim-treesitter-textobjects.move")
		local swap = require("nvim-treesitter-textobjects.swap")

		---Map a textobject in operator-pending and visual mode.
		---@param lhs string
		---@param query string
		---@param desc string
		local function map_select(lhs, query, desc)
			vim.keymap.set({ "x", "o" }, lhs, function()
				select.select_textobject(query, "textobjects")
			end, { desc = desc })
		end

		map_select("af", "@function.outer", "Around function")
		map_select("if", "@function.inner", "Inside function")
		map_select("ac", "@class.outer", "Around class")
		map_select("ic", "@class.inner", "Inside class")
		map_select("aa", "@parameter.outer", "Around parameter")
		map_select("ia", "@parameter.inner", "Inside parameter")
		map_select("al", "@loop.outer", "Around loop")
		map_select("il", "@loop.inner", "Inside loop")
		map_select("ai", "@conditional.outer", "Around conditional")
		map_select("ii", "@conditional.inner", "Inside conditional")
		map_select("a/", "@comment.outer", "Around comment")

		---Map a motion jump in normal, visual and operator-pending mode.
		---@param lhs string
		---@param fn fun(query: string, group: string)
		---@param query string
		---@param desc string
		local function map_move(lhs, fn, query, desc)
			vim.keymap.set({ "n", "x", "o" }, lhs, function()
				fn(query, "textobjects")
			end, { desc = desc })
		end

		map_move("]f", move.goto_next_start, "@function.outer", "Next function start")
		map_move("]F", move.goto_next_end, "@function.outer", "Next function end")
		map_move("[f", move.goto_previous_start, "@function.outer", "Previous function start")
		map_move("[F", move.goto_previous_end, "@function.outer", "Previous function end")
		map_move("]k", move.goto_next_start, "@class.outer", "Next class start")
		map_move("[k", move.goto_previous_start, "@class.outer", "Previous class start")
		map_move("]a", move.goto_next_start, "@parameter.inner", "Next parameter")
		map_move("[a", move.goto_previous_start, "@parameter.inner", "Previous parameter")
		map_move("]l", move.goto_next_start, "@loop.outer", "Next loop")
		map_move("[l", move.goto_previous_start, "@loop.outer", "Previous loop")

		vim.keymap.set("n", "<leader>cs", function()
			swap.swap_next("@parameter.inner")
		end, { desc = "Swap parameter with next" })
		vim.keymap.set("n", "<leader>cS", function()
			swap.swap_previous("@parameter.inner")
		end, { desc = "Swap parameter with previous" })
	end,
}
