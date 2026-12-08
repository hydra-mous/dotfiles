---@type LazySpec
return {
	"HakonHarnes/img-clip.nvim",
	event = "VeryLazy",
	---@type table
	opts = {
		default = {
			dir_path = "assets/imgs", -- same folder as obsidian `attachments.img_folder`
			relative_to_current_file = false,
			prompt_for_file_name = true,
			show_dir_path_in_prompt = true,
			drag_and_drop = { insert_mode = true },
		},
		filetypes = {
			markdown = {
				url_encode_path = true,
				template = "![$CURSOR]($FILE_PATH)",
				download_images = true,
			},
			-- Custom template for neorg; verify against your neorg version
			norg = { template = ".image $FILE_PATH" },
		},
	},
	keys = {
		{ "<leader>ni", "<cmd>PasteImage<cr>", desc = "Paste image from clipboard" },
	},
}
