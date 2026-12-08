---@type LazySpec
return {
    {
        "nvim-telescope/telescope.nvim",
        dependencies = { "nvim-telescope/telescope-ui-select.nvim" },
        ---@param _ table
        ---@param opts table
        ---@return table
        opts = function(_, opts)
            opts.extensions = opts.extensions or {}
            opts.extensions["ui-select"] = { require("telescope.themes").get_dropdown({}) }
            opts.load_extensions = opts.load_extensions or {}
            table.insert(opts.load_extensions, "ui-select")
            return opts
        end,
    },
}
