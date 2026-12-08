---@type LazySpec
return {
    {
        "nvim-telescope/telescope.nvim",
        dependencies = {
            {
                "nvim-telescope/telescope-fzf-native.nvim",
                build = "make", -- cần `make` và trình biên dịch C
                cond = function() return vim.fn.executable("make") == 1 end,
            },
        },
        opts = {
            extensions = {
                fzf = { fuzzy = true, override_generic_sorter = true, override_file_sorter = true, case_mode = "smart_case" },
            },
            load_extensions = { "fzf" },
        },
    },
}
