return {
  {
    "mfussenegger/nvim-dap-python",
    ft = "python",
    dependencies = { "mfussenegger/nvim-dap" },
    config = function()
      -- Tự tìm python trong .venv
      local path = vim.fn.exepath("python")
      local cwd = vim.fn.getcwd()
      if vim.fn.executable(cwd .. "/.venv/bin/python") == 1 then
        path = cwd .. "/.venv/bin/python"
      end
      require("dap-python").setup(path)
    end,
  },
}
