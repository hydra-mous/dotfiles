return {
	"obsidian-nvim/obsidian.nvim",
	version = "*",
	lazy = false,
	ft = "markdown",
	---@return LazyKeySpec[]
	keys = function()
		local prefix = "<leader>O"
		return {
			{ prefix .. "o", "<cmd>Obsidian open<CR>", desc = "[OBSIDIAN]: Open on App" },
			{ prefix .. "g", "<cmd>Obsidian search<CR>", desc = "[OBSIDIAN]: Grep" },
			{ prefix .. "n", "<cmd>Obsidian new<CR>", desc = "[OBSIDIAN]: New Note" },
			{ prefix .. "N", "<cmd>Obsidian new_from_template<CR>", desc = "[OBSIDIAN]: New Note (Template)" },
			{ prefix .. "<space>", "<cmd>Obsidian quick_switch<CR>", desc = "[OBSIDIAN]: Find Files" },
			{ prefix .. "b", "<cmd>Obsidian backlinks<CR>", desc = "[OBSIDIAN]: Backlinks" },
			{ prefix .. "t", "<cmd>Obsidian tags<CR>", desc = "[OBSIDIAN]: Tags" },
			{ prefix .. "T", "<cmd>Obsidian template<CR>", desc = "[OBSIDIAN]: Template" },
			{ prefix .. "L", "<cmd>Obsidian link<CR>", mode = "v", desc = "[OBSIDIAN]: Link" },
			{ prefix .. "l", "<cmd>Obsidian links<CR>", desc = "[OBSIDIAN]: Links" },
			{ prefix .. "l", "<cmd>Obsidian link_new<CR>", mode = "v", desc = "[OBSIDIAN]: New Link" },
			{
				prefix .. "e",
				"<cmd>Obsidian extract_note<CR>",
				mode = "v",
				desc = "[OBSIDIAN]: Extract Note",
			},
			{ prefix .. "w", "<cmd>Obsidian workspace<CR>", desc = "[OBSIDIAN]: Workspace" },
			{ prefix .. "r", "<cmd>Obsidian rename<CR>", desc = "[OBSIDIAN]: Rename" },
			{ prefix .. "i", "<cmd>Obsidian paste_img<CR>", desc = "[OBSIDIAN]: Paste Image" },
			{ prefix .. "d", "<cmd>Obsidian dailies<CR>", desc = "[OBSIDIAN]: Daily Notes" },
			{ prefix .. "p", "<cmd>Obsidian properties<CR>", desc = "[OBSIDIAN]: Properties" },
		}
	end,

	---@module 'obsidian'
	---@type obsidian.config
	opts = {
		legacy_commands = false,
		workspaces = {
			{
				name = "personal",
				path = "~/ObsidianVaults/Personal",
			},
			{
				name = "workspace",
				path = "~/ObsidianVaults/Workspace",
			},
		},
		picker = {
			name = "telescope.nvim",
		},
		completion = {
			min_chars = 2,
			match_case = true,
			create_new = true,
		},
		ui = {
			enable = false,
		},
	},
}
