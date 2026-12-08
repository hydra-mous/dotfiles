return {
  {
    "jay-babu/mason-nvim-dap.nvim",
    dependencies = {
      "williamboman/mason.nvim",
      "mfussenegger/nvim-dap",
    },
    opts = {
      -- Những adapter mà plugin riêng sẽ lo → exclude
      ensure_installed = {
        "python",      -- vẫn cài, nhưng config để nvim-dap-python lo
        "delve",
        "codelldb",
        "js",
      },
      automatic_installation = true,
      handlers = {
        -- Để trống = dùng default setup của mason-nvim-dap
        -- Exclude những cái đã có plugin riêng
        python = function() end, -- nvim-dap-python sẽ config
        delve  = function() end, -- nvim-dap-go sẽ config
        -- codelldb giữ default (cho C/C++), Rust để rustaceanvim lo
      },
    },
  },
}
