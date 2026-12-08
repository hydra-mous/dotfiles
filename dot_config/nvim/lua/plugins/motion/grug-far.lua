---Mở grug-far với nội dung điền sẵn.
---@param prefills? { search?: string, paths?: string, filesFilter?: string }
local function open(prefills)
  require("grug-far").open({ prefills = prefills })
end

---@type LazyKeysSpec[]
local keys = {
  { "<leader>sr", function() open() end, desc = "Search & replace (project)" },
  {
    "<leader>sw",
    function() open({ search = vim.fn.expand("<cword>") }) end,
    desc = "Replace word under cursor",
  },
  {
    "<leader>sf",
    function() open({ paths = vim.fn.expand("%") }) end,
    desc = "Search & replace (current file)",
  },
  {
    "<leader>sr",
    function() require("grug-far").with_visual_selection() end,
    mode = "x",
    desc = "Replace selection",
  },
}

---@type LazySpec
return {
  {
    "MagicDuck/grug-far.nvim",
    cmd = "GrugFar",
    keys = keys,
    ---@type GrugFarOptionsOverride
    opts = {
      headerMaxWidth = 80,
      transient = true, -- buffer tự đóng khi không còn cửa sổ nào hiển thị nó
    },
  },
}
