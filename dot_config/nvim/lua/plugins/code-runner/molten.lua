---@type LazySpec
return {
	"benlubas/molten-nvim",
	version = "^1.0.0",
	-- Python deps: pip install pynvim jupyter_client cairosvg plotly kaleido pnglatex pyperclip nbformat
	build = ":UpdateRemotePlugins",
	dependencies = { "3rd/image.nvim" },
	ft = { "python", "quarto", "markdown", "julia" },
	cmd = {
		"MoltenInit",
		"MoltenInfo",
		"MoltenImportOutput",
		"MoltenExportOutput",
	},
	init = function()
		vim.g.molten_image_provider = "image.nvim"
		vim.g.molten_output_win_max_height = 20
		vim.g.molten_auto_open_output = false
		vim.g.molten_wrap_output = true
		vim.g.molten_virt_text_output = true
		vim.g.molten_virt_lines_off_by_1 = true
		vim.g.molten_use_border_highlights = true
		vim.g.molten_output_win_border = "rounded"

		-- Keep outputs in sync with *.ipynb files (works together with jupytext).
		require("features.overseer.templates.notebook").setup()
	end,
	keys = {
		{ "<leader>ji", "<cmd>MoltenInit<cr>", desc = "[NOTEBOOK]: init kernel" },
		{ "<leader>jI", "<cmd>MoltenInfo<cr>", desc = "[NOTEBOOK]: kernel info" },
		{ "<leader>je", "<cmd>MoltenEvaluateOperator<cr>", desc = "[NOTEBOOK]: evaluate operator" },
		{ "<leader>jl", "<cmd>MoltenEvaluateLine<cr>", desc = "[NOTEBOOK]: evaluate line" },
		{
			"<leader>jv",
			":<C-u>MoltenEvaluateVisual<cr>gv",
			mode = "v",
			silent = true,
			desc = "[NOTEBOOK]: evaluate selection",
		},
		{ "<leader>jr", "<cmd>MoltenReevaluateCell<cr>", desc = "[NOTEBOOK]: re-evaluate cell" },
		{ "<leader>jd", "<cmd>MoltenDelete<cr>", desc = "[NOTEBOOK]: delete cell" },
		{ "<leader>jo", "<cmd>noautocmd MoltenEnterOutput<cr>", desc = "[NOTEBOOK]: enter output window" },
		{ "<leader>jO", "<cmd>MoltenShowOutput<cr>", desc = "[NOTEBOOK]: show output" },
		{ "<leader>jh", "<cmd>MoltenHideOutput<cr>", desc = "[NOTEBOOK]: hide output" },
		{ "<leader>jn", "<cmd>MoltenNext<cr>", desc = "[NOTEBOOK]: next cell" },
		{ "<leader>jp", "<cmd>MoltenPrev<cr>", desc = "[NOTEBOOK]: previous cell" },
		{ "<leader>jR", "<cmd>MoltenRestart!<cr>", desc = "[NOTEBOOK]: restart kernel" },
		{ "<leader>jx", "<cmd>MoltenInterrupt<cr>", desc = "[NOTEBOOK]: interrupt kernel" },
		{ "<leader>jX", "<cmd>MoltenDeinit<cr>", desc = "[NOTEBOOK]: stop kernel" },
	},
}
