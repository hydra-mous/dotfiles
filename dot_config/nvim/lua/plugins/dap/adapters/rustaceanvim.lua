-- lua/plugins/dap/lang/rust.lua  (hoặc plugins/rust.lua)
return {
  {
    "mrcjkb/rustaceanvim",
    version = "^6",
    ft = "rust",
    dependencies = { "mfussenegger/nvim-dap" },
    init = function()
      vim.g.rustaceanvim = {
        -- LSP do rustaceanvim lo, không đụng lspconfig
        server = {
          -- on_attach / default_settings nếu cần
          -- on_attach = function(client, bufnr) ... end,
        },
        dap = {
          autoload_configurations = true, -- tự load khi LSP attach
        },
      }
    end,
  },
}
