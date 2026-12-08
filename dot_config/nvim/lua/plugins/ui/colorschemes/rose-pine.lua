return {
    {
        "rose-pine/neovim",
        name = "rose-pine",
        lazy = false,
        
        config = function ()
            require("rose-pine").setup({
                variant = "main",
                dark_variant = "moon"
            })
        end

    }
}
