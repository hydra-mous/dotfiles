local function lsp_clients()
	local clients = vim.lsp.get_clients({ bufnr = 0 })
	if #clients == 0 then
		return ""
	end
	local names = {}
	for _, c in ipairs(clients) do
		table.insert(names, c.name)
	end
	return " " .. table.concat(names, ", ")
end

return {
	"nvim-lualine/lualine.nvim",
	event = "VeryLazy",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	config = function()

		require("lualine").setup({
			options = {
				icons_enabled = true,
				global_status = true,
				theme = "auto",
				component_separators = { left = "", right = "" },
				section_separators = { left = "", right = "" },
				disabled_filetypes = {
					statusline = { "dashboadd", "alpha", "starter", "snacks_dashboard" },
					winbar = {},
				},
				always_divide_middle = true,
				always_show_tabline = true,
			},
			sections = {
				lualine_a = { "mode" },
				lualine_b = {
					"branch",
					{
						"diff",
						symbols = { added = " ", modified = " ", removed = " " },
					},
					{
						"diagnostics",
						sources = { "nvim_diagnostic" },
						symbols = {
							error = " ",
							warn = " ",
							info = " ",
							hint = " ",
						},
					},
				},
				lualine_c = {
					{
						"filename",
						path = 1,
						symbols = {
							modified = " ●",
							readonly = " ",
							unnamed = "[No Name]",
						},
					},
				},
				lualine_x = {
					-- Noice: macro recording / pending command / search count
					{
						function()
							return require("noice").api.status.mode.get
						end,
						cond = function()
							local ok, noice = pcall(require, "noice")
							return ok and noice.api.status.mode.has
						end,
						color = { fg = "#ff9e64" },
					},
					{
						function()
							return require("noice").api.status.command.get
						end,
						cond = function()
							local ok, noice = pcall(require, "noice")
							return ok and noice.api.status.command.has
						end,
					},
					{
						function()
							return require("noice").api.status.search.get
						end,
						cond = function()
							local ok, noice = pcall(require, "noice")
							return ok and noice.api.status.search.has
						end,
					},
					{
						lsp_clients,
						cond = function()
							return vim.bo.buftype == ""
						end,
					},
					"encoding",
					"fileformat",
					"filetype",
				},
				lualine_y = { "progress", "tabs" },
				lualine_z = {
					{ "location", separator = "" },
					{
						function()
							return ""
						end,
						padding = { left = 0, right = 1 },
					},
					{
						"datetime",
						style = "%a %H:%M",
					},
				},
			},
			inactive_sections = {
				lualine_a = {},
				lualine_b = {},
				lualine_c = { { "filename", path = 1 } },
				lualine_x = {
					{ "location", separator = "" },
					{
						function()
							return ""
						end,
						padding = { left = 0, right = 1 },
					},
				},
				lualine_y = {},
				lualine_z = {},
			},

			tabline = {}, -- để trống nếu dùng bufferline / tabby
			extensions = { "lazy", "mason", "nvim-dap-ui", "trouble", "quickfix", "fugitive" },
		})
	end,
}
