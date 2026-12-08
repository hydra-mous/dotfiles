

---@module "lazy"
---@type LazySpec
return {
	"kevinhwang91/nvim-ufo",

	event = { "BufReadPost", "BufNewFile" },

	dependencies = {
		"kevinhwang91/promise-async",
		"luukvbaal/statuscol.nvim",
	},

	-- =========================================
	-- Keymaps
	-- =========================================
	keys = function()
		local ufo = require("ufo")

		local keymaps = {
			-- Open / Close all folds
			{
				"zR",
				ufo.openAllFolds,
				desc = "Fold: Open all folds",
			},
			{
				"zM",
				ufo.closeAllFolds,
				desc = "Fold: Close all folds",
			},

			-- Open / Close by level
			{
				"zr",
				ufo.openFoldsExceptKinds,
				desc = "Fold: Open one level",
			},
			{
				"zm",
				ufo.closeFoldsWith,
				desc = "Fold: Close one level",
			},

			-- Cursor fold operations
			{
				"zc",
				"zc",
				desc = "Fold: Close fold under cursor",
			},
			{
				"zo",
				"zo",
				desc = "Fold: Open fold under cursor",
			},
			{
				"za",
				"za",
				desc = "Fold: Toggle fold under cursor",
			},

			-- Recursive operations
			{
				"zC",
				"zC",
				desc = "Fold: Close fold recursively",
			},
			{
				"zO",
				"zO",
				desc = "Fold: Open fold recursively",
			},
			{
				"zA",
				"zA",
				desc = "Fold: Toggle fold recursively",
			},

			-- Navigation
			{
				"zj",
				"zj",
				desc = "Fold: Next fold",
			},
			{
				"zk",
				"zk",
				desc = "Fold: Previous fold",
			},
			{
				"K",
				function()
					local winid = ufo.peekFoldedLinesUnderCursor()

					if not winid then
						vim.lsp.buf.hover()
					end
				end,
				desc = "Fold: Peek fold / LSP Hover",
			},
		}

		return keymaps
	end,

	-- =========================================
	-- Initialization
	-- =========================================
	init = function()
		vim.o.foldcolumn = "1"
		vim.o.foldlevel = 99
		vim.o.foldlevelstart = 99
		vim.o.foldenable = true

		vim.o.fillchars = table.concat({
			"eob: ",
			"fold: ",
			"foldopen:",
			"foldsep: ",
			"foldclose:",
		}, ",")
	end,

	-- =========================================
	-- Options
	-- =========================================
	opts = {
		-- Provider selector
		-- Priority: Treesitter -> Indent
		provider_selector = function(bufnr, filetype, buftype)
			local excluded_ft = {
				"help",
				"qf",
				"lazy",
				"mason",
				"noice",
				"notify",
				"oil",
				"neo-tree",
				"TelescopePrompt",
				"snacks_picker_input",
				"dashboard",
				"alpha",
				"toggleterm",
			}

			-- Exclude special filetypes and buffer types
			if vim.tbl_contains(excluded_ft, filetype)
				or buftype ~= ""
			then
				return ""
			end

			-- Check Treesitter parser
			local ok = pcall(vim.treesitter.get_parser, bufnr)

			if ok then
				return { "treesitter", "indent" }
			end

			return { "indent" }
		end,

		-- Automatically close specific fold kinds
		close_fold_kinds_for_ft = {
			default = { "imports", "comment" },

			-- json = { "array" },
			-- yaml = { "array", "object" },
		},

		-- Preview window
		preview = {
			win_config = {
				border = "rounded",
				winblend = 12,
				winhighlight = "Normal:Normal",
				maxheight = 20,
			},

			mappings = {
				scrollU = "<C-u>",
				scrollD = "<C-d>",
				jumpTop = "[",
				jumpBot = "]",
			},
		},

		-- Fold virtual text handler
		fold_virt_text_handler = function(
			virtText,
			lnum,
			endLnum,
			width,
			truncate
		)
			local newVirtText = {}

			local suffix = (" 󰁂 %d "):format(endLnum - lnum)
			local suffixWidth = vim.fn.strdisplaywidth(suffix)

			local targetWidth = width - suffixWidth
			local currentWidth = 0

			for _, chunk in ipairs(virtText) do
				local chunkText = chunk[1]
				local chunkWidth = vim.fn.strdisplaywidth(chunkText)

				if targetWidth > currentWidth + chunkWidth then
					table.insert(newVirtText, chunk)
				else
					chunkText = truncate(
						chunkText,
						targetWidth - currentWidth
					)

					local hlGroup = chunk[2]

					table.insert(newVirtText, {
						chunkText,
						hlGroup,
					})

					chunkWidth = vim.fn.strdisplaywidth(chunkText)

					-- Add remaining padding
					if currentWidth + chunkWidth < targetWidth then
						suffix = suffix
							.. (" "):rep(
								targetWidth - currentWidth - chunkWidth
							)
					end

					break
				end

				currentWidth = currentWidth + chunkWidth
			end

			table.insert(newVirtText, {
				suffix,
				"MoreMsg",
			})

			return newVirtText
		end,
	},

	-- =========================================
	-- Setup
	-- =========================================
	config = function(_, opts)
		require("ufo").setup(opts)
	end,
}
