return {
      "rachartier/tiny-inline-diagnostic.nvim",
      event = "LspAttach",
      priority = 1000,
      opts = {
        preset = "modern",
        options = {
            show_source = {
                enabled = true,
                if_many = true,
            },
            use_icons_from_diagnostic = true,
            multilines = {
                enabled = true,
                always_show = false,
                tabstop = 8
            },
            break_line = {
                enabled = true,
                after = 30,
            }
        }
    },
  }
