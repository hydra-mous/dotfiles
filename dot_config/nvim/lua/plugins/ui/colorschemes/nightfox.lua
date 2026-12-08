return {
    {
        "EdenEast/nightfox.nvim",
        name = "nightfox",

        config = function()
            require("nightfox").setup({
                options = {
                    styles = {
                        comments = "italic",
                        keywords = "bold",
                        types = "italic,bold",
                    }
                }
            })
        end 
    }
}
