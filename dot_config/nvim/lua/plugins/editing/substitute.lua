return {
    {
        "gbprod/substitute.nvim",
        event = "VeryLazy",
        lazy = false,
        dependencies = {
            "gbprod/yanky.nvim"
        },
        opts = { 
            on_substitute = function() 
                require("yanky.integration").substitute()
            end, 
            yank_substituted_text = false, 
            preserve_cursor_position = false,
  modifiers = nil,
  highlight_substituted_text = {
    enabled = true,
    timer = 200,
  },
  range = {
    prefix = "s",
    prompt_current_text = false,
    confirm = false,
    complete_word = false,
    subject = nil,
    range = nil,
    suffix = "",
    auto_apply = false,
    cursor_position = "end",
  },
  exchange = {
    motion = false,
    use_esc_to_cancel = true,
    preserve_cursor_position = false,
  },
        },
        keys = {
            -- Normal
            { "s" , function() require("substitute").operator() end, desc = "Substitute" },
            { "sl" , function() require("substitute").line() end, desc = "Substitute Line" },
            { "S" , function() require("substitute").eol() end, desc = "Substitute to EOL" },

            -- Visual
            { mode = { "x" }, "s" , function() require("substitute").visual() end, desc = "Substitute Visual" },

            -- Exchange
            { "sx" , function() require("substitute.exchange").operator() end, desc = "Substitute Exchange" },
            { "sxl" , function() require("substitute.exchange").line() end, desc = "Substitute Exchange Line" },
            { "sxc" , function() require("substitute.exchange").cancel() end, desc = "Substitute Exchange Cancel" },
        }
            }
}
