---@type LazySpec
return {
    {
        "nvim-telescope/telescope.nvim",
        dependencies = { "debugloop/telescope-undo.nvim" },
        keys = { { "<leader>fu", "<cmd>Telescope undo<cr>", desc = "Undo history" } },
        opts = {
            extensions = {
                undo = { side_by_side = true, layout_strategy = "vertical", layout_config = { preview_height = 0.6 } },
            },
            load_extensions = { "undo" },
        },
    },
}
