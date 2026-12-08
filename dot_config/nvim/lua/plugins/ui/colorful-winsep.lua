return {
    {
        "nvim-zh/colorful-winsep.nvim",
        lazy = false,
        event = { "WinLeave", "WinNew" },

        config = function() 
            require("colorful-winsep").setup({
                border = "double",
                animate = {
                    ---@type "shift"|"progressive"|false
                    enabled = "shift", -- false to disable or choose a option below (e.g. "shift") and set option for it if needed
                    shift = {
                        delay = 16, -- about 60fps
                        frames = 15, -- how many frames are required to complete the animation
                        easing = "ease_out_cubic", -- available algorithms: linear, ease_out_cubic, ease_in_out_sine, ease_out_quad, ease_out_expo
                    },
                    progressive = {
                        delay = 16,
                        vertical_lerp_factor = 0.15, -- between 0 and 1
                        horizontal_lerp_factor = 0.15, -- between 0 and 1
                    },
                }
            })
        end,
    }
}
