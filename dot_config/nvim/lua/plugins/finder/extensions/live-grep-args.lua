---@type LazySpec
return {
    {
        "nvim-telescope/telescope.nvim",
        dependencies = { { "nvim-telescope/telescope-live-grep-args.nvim", version = "^1.0.0" } },
        keys = {
            {
                "<leader>fG",
                function() require("telescope").extensions.live_grep_args.live_grep_args() end,
                desc = "Live grep (rg args)",
            },
        },
        ---@param _ table
        ---@param opts table
        ---@return table
        opts = function(_, opts)
            local lga = require("telescope-live-grep-args.actions")
            opts.extensions = opts.extensions or {}
            opts.extensions.live_grep_args = {
                auto_quoting = true,
                mappings = {
                    i = {
                        ["<C-g>"] = lga.quote_prompt(),              -- đặt nội dung trong dấu nháy
                        ["<C-f>"] = lga.quote_prompt({ postfix = " --iglob " }), -- rồi thêm bộ lọc file
                    },
                },
            }
            opts.load_extensions = opts.load_extensions or {}
            table.insert(opts.load_extensions, "live_grep_args")
            return opts
        end,
    },
}
