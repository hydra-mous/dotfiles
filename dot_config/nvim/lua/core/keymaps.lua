local opts = { noremap = true, silent = true }
local keymap = vim.keymap.set

vim.g.maploader = " "
vim.g.maplocalloader = " "

-- File Explorer
keymap("n", "-", "<CMD>Oil --float<CR>", { desc = "File Explorer" })

-- Comment
keymap("n", "]t", function() todo_comments.jump_next() end, { desc = "Next todo comment" })
keymap("n", "[t", function() todo_comments.jump_prev() end, { desc = "Previous todo comment" })

-- MiniFiles
--keymap("n", "<leader>ee", "<cmd>lua MiniFiles.open()<CR>", { desc = "Toggle mini file explorer" }) 
--keymap("n", "<leader>ef", function()
--    MiniFiles.open(vim.api.nvim_buf_get_name(0), false)
--    MiniFiles.reveal_cwd()
--end, { desc = "Toggle into currently opened file" })

-- Better Up/Down
keymap({ "n", "x" }, "j", "v:count == 0 ? 'gj' : 'j'", { desc = "Down", expr = true, silent = true })
keymap({ "n", "x" }, "<Down>", "v:count == 0 ? 'gj' : 'j'", { desc = "Down", expr = true, silent = true })
keymap({ "n", "x" }, "k", "v:count == 0 ? 'gk' : 'k'", { desc = "Up", expr = true, silent = true })
keymap({ "n", "x" }, "<Up>", "v:count == 0 ? 'gk' : 'k'", { desc = "Up", expr = true, silent = true })

-- Window navigation
keymap("n", "<C-h>", "<C-w>h", { desc = "Go to Left Window", remap = true })
keymap("n", "<C-l>", "<C-w>l", { desc = "Go to Right Window", remap = true })
keymap("n", "<C-j>", "<C-w>j", { desc = "Go to Upper Window", remap = true })
keymap("n", "<C-k>", "<C-w>k", { desc = "Go to Lower Window", remap = true })

-- Resize window using <ctrl> ar    row keys
keymap("n", "<C-Up>", "<cmd>resize +2<cr>", { desc = "Increase Window Height" })
keymap("n", "<C-Down>", "<cmd>resize -2<cr>", { desc = "Decrease Window Height" })
keymap("n", "<C-Left>", "<cmd>vertical resize -2<cr>", { desc = "Decrease Window Width" })
keymap("n", "<C-Right>", "<cmd>vertical resize +2<cr>", { desc = "Increase Window Width" })

-- Move lines
keymap("n", "<A-j>", "<cmd>execute 'move .+' . v:count1<cr>==", { desc = "Move Down" })
keymap("n", "<A-k>", "<cmd>execute 'move .-' . (v:count1 + 1)<cr>==", { desc = "Move Up" })
keymap("i", "<A-j>", "<esc><cmd>m .+1<cr>==gi", { desc = "Move Down" })
keymap("i", "<A-k>", "<esc><cmd>m .-2<cr>==gi", { desc = "Move Up" })
keymap("v", "<A-j>", ":<C-u>execute \"'<,'>move '>+\" . v:count1<cr>gv=gv", { desc = "Move Down" })
keymap("v", "<A-k>", ":<C-u>execute \"'<,'>move '<-\" . (v:count1 + 1)<cr>gv=gv", { desc = "Move Up" })

-- Save file
keymap({ "i", "x", "n", "s" }, "<C-s>", "<cmd>w<cr><esc>", { desc = "Save File" })


-- Better indenting
keymap("v", "<", "<gv", opts)

keymap("v", ">", ">gv", opts)

-- Quit
keymap("n", "<leader>qq", "<cmd>qa<cr>", { desc = "Quit All" })


-- tabs
keymap("n", "<leader><tab>l", "<cmd>tablast<cr>", { desc = "Last Tab" })
keymap("n", "<leader><tab>o", "<cmd>tabonly<cr>", { desc = "Close Other Tabs" })
keymap("n", "<leader><tab>f", "<cmd>tabfirst<cr>", { desc = "First Tab" })
keymap("n", "<leader><tab><tab>", "<cmd>tabnew<cr>", { desc = "New Tab" })
keymap("n", "<leader><tab>]", "<cmd>tabnext<cr>", { desc = "Next Tab" })
keymap("n", "<leader><tab>d", "<cmd>tabclose<cr>", { desc = "Close Tab" })
keymap("n", "<leader><tab>[", "<cmd>tabprevious<cr>", { desc = "Previous Tab" })


keymap("n", "<leader>th", function()
    local ok, snacks = pcall(require, "snacks")

    if not ok then
        vim.notify("snacks.nvim is not loaded", vim.log.levels.WARN)
        return
    end

    snacks.picker.colorschemes()
end, {
    desc = "Find Themes",
})
