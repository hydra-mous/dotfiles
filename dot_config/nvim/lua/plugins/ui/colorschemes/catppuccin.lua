return {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = false,

    config = function () 
        require("catppuccin").setup({
            flavour = "macchiato",
            background = {
                light = "latte",
                dark = "macchiato",
            },
            transparent_background = false,
            float = {
                transparent = true,
                solid = true,
            }
        })
        
        vim.cmd.colorscheme("catppuccin-macchiato")
    end
}
