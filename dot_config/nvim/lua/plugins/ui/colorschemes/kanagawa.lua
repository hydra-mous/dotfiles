return {
    {
        "rebelot/kanagawa.nvim",
        lazy = false,
        name = "kanagawa",
        config = function() 
            
            local kanagawa = require("kanagawa")

            kanagawa.setup({
                theme = "wave",
                background = {
                    dark = "dragon",
                    light = "lotus",
                },
            })
        end,
    }
}
