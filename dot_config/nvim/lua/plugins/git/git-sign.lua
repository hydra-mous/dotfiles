---@type LazySpec
return {
	"lewis6991/gitsigns.nvim",
	event = { "BufReadPre", "BufNewFile" },
	opts = {
		signs = {
			add = { text = "▎" },
			change = { text = "▎" },
			delete = { text = "" },
			topdelete = { text = "" },
			changedelete = { text = "▎" },
			untracked = { text = "▎" },
		},
		signs_staged = {
			add = { text = "▎" },
			change = { text = "▎" },
			delete = { text = "" },
			topdelete = { text = "" },
			changedelete = { text = "▎" },
		},
		current_line_blame = false,
		current_line_blame_opts = { delay = 300, virt_text_pos = "eol" },
		preview_config = { border = "rounded" },

		---@param bufnr integer
		on_attach = function(bufnr)
			local gs = require("gitsigns")

			---@param mode string|string[]
			---@param lhs string
			---@param rhs string|function
			---@param desc string
			local function map(mode, lhs, rhs, desc)
				vim.keymap.set(mode, lhs, rhs, { buffer = bufnr, desc = "[GIT]: " .. desc })
			end

			-- Navigation (falls back to native ]c / [c inside diff mode)
			map("n", "]h", function()
				if vim.wo.diff then
					vim.cmd.normal({ "]c", bang = true })
				else
					gs.nav_hunk("next")
				end
			end, "Next hunk")
			map("n", "[h", function()
				if vim.wo.diff then
					vim.cmd.normal({ "[c", bang = true })
				else
					gs.nav_hunk("prev")
				end
			end, "Previous hunk")

			-- Hunk actions (stage_hunk on an already staged hunk unstages it)
			map({ "n", "v" }, "<leader>ghs", function()
				if vim.fn.mode():match("[vV]") then
					gs.stage_hunk({ vim.fn.line("."), vim.fn.line("v") })
				else
					gs.stage_hunk()
				end
			end, "Stage / unstage hunk")
			map({ "n", "v" }, "<leader>ghr", function()
				if vim.fn.mode():match("[vV]") then
					gs.reset_hunk({ vim.fn.line("."), vim.fn.line("v") })
				else
					gs.reset_hunk()
				end
			end, "Reset hunk")
			map("n", "<leader>ghS", gs.stage_buffer, "Stage buffer")
			map("n", "<leader>ghR", gs.reset_buffer, "Reset buffer")
			map("n", "<leader>ghp", gs.preview_hunk, "Preview hunk")
			map("n", "<leader>ghi", gs.preview_hunk_inline, "Preview hunk (inline)")
			map("n", "<leader>ghb", function()
				gs.blame_line({ full = true })
			end, "Blame line (full)")
			map("n", "<leader>ghB", gs.blame, "Blame buffer")
			map("n", "<leader>ghd", gs.diffthis, "Diff this (index)")
			map("n", "<leader>ghD", function()
				gs.diffthis("~")
			end, "Diff this (HEAD~)")
			map("n", "<leader>ghq", function()
				gs.setqflist("all")
			end, "All hunks to quickfix")

			-- Toggles
			map("n", "<leader>gtb", gs.toggle_current_line_blame, "Toggle line blame")
			map("n", "<leader>gtw", gs.toggle_word_diff, "Toggle word diff")
			map("n", "<leader>gtd", gs.toggle_deleted, "Toggle deleted lines")

			-- Text object: `ih` = hunk
			map({ "o", "x" }, "ih", gs.select_hunk, "Select hunk")
		end,
	},
}
