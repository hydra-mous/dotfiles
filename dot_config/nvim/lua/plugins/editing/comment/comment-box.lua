---@type LazySpec
return {
	"LudoPinelli/comment-box.nvim",
	cmd = { "CBllbox", "CBccbox", "CBllline", "CBline", "CBd", "CBy", "CBcatalog" },
	keys = {
		{ "<leader>Cb", "<CMD>CBccbox<CR>",   mode = { "n", "v" }, desc = "[COMMENT]: Box center" },
		{ "<leader>CB", "<CMD>CBllbox<CR>",   mode = { "n", "v" }, desc = "[COMMENT]: Box left" },
		{ "<leader>Ct", "<CMD>CBllline<CR>",  mode = { "n", "v" }, desc = "[COMMENT]: Title line" },
		{ "<leader>Cl", "<CMD>CBline<CR>",    mode = { "n", "v" }, desc = "[COMMENT]: Plain line" },
		{ "<leader>Cd", "<CMD>CBd<CR>",       mode = { "n", "v" }, desc = "[COMMENT]: Remove comment box" },
		{ "<leader>Cy", "<CMD>CBy<CR>",       mode = { "n", "v" }, desc = "[COMMENT]: Yank comment box content" },
		{ "<leader>Cc", "<CMD>CBcatalog<CR>", mode = { "n", "v" }, desc = "[COMMENT]: Open catalog" },
	},
    opts = {},
}
