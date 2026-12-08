return {
	"luckasRanarison/nvim-devdocs",
	dependencies = {
		"nvim-lua/plenary.nvim",
		"nvim-telescope/telescope.nvim",
		"nvim-treesitter/nvim-treesitter",
	},
	cmd = {
		"DevdocsFetch",
		"DevdocsInstall",
		"DevdocsUninstall",
		"DevdocsOpen",
		"DevdocsOpenFloat",
		"DevdocsOpenCurrent",
		"DevdocsOpenCurrentFloat",
		"DevdocsUpdate",
		"DevdocsUpdateAll",
		"DevdocsToggle",
	},
	keys = {
		{ "<leader>hd", "<cmd>DevdocsOpenFloat<cr>",        desc = "[DEVDOCS]: pick doc (float)" },
		{ "<leader>hc", "<cmd>DevdocsOpenCurrentFloat<cr>", desc = "[DEVDOCS]: current filetype" },
		{ "<leader>hi", "<cmd>DevdocsInstall<cr>",          desc = "[DEVDOCS]: install docs" },
	},
	opts = {
		dir_path = vim.fn.stdpath("data") .. "/devdocs",
		telescope = {},
		float_win = {
			relative = "editor",
			height = 30,
			width = 110,
			border = "rounded",
		},
		wrap = true,
		previewer_cmd = nil,
		after_open = function(bufnr)
			vim.api.nvim_buf_set_keymap(bufnr, "n", "q",     ":close<CR>", { desc = "[DEVDOCS]: Close" })
			vim.api.nvim_buf_set_keymap(bufnr, "n", "<Esc>", ":close<CR>", { desc = "[DEVDOCS]: Close" })
		end,
	},

    config = function (_, opts)
        require("nvim-devdocs").setup(opts)
    end
}
