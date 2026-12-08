return {
    'theHamsta/nvim-dap-virtual-text',
    dependencies = {
        'mfussenegger/nvim-dap',
        'nvim-treesitter/nvim-treesitter'
    },
    opts = {
      enabled = true,
      highlight_changed_variables = true,
      highlight_new_as_changed = true,
      show_stop_reason = true,
      virt_text_pos = "eol",
    },
}
