-- Clear search highlighting
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<cr>")

-- Easier window navigation
vim.keymap.set("n", "<C-h>", "<C-w>h")
vim.keymap.set("n", "<C-j>", "<C-w>j")
vim.keymap.set("n", "<C-k>", "<C-w>k")
vim.keymap.set("n", "<C-l>", "<C-w>l")

-- Keep selection when indenting
vim.keymap.set("v", "<", "<gv")
vim.keymap.set("v", ">", ">gv")

-- Center cursor when scrolling
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")

-- Quickly save
vim.keymap.set("n", "<leader>w", "<cmd>w<cr>")

-- Open an integrated terminal
vim.keymap.set("n", "<leader>t", "<cmd>botright 12split | terminal<cr>")

-- Format current file
vim.keymap.set("n", "<leader>cf", function()
    local view = vim.fn.winsaveview()
    vim.cmd("normal! gggqG")
    vim.fn.winrestview(view)
end, {
    desc = "Format current file",
})

-- Format entire project
vim.keymap.set("n", "<leader>cp",
    "<cmd>FormatProject<cr>", {
        desc = "Format entire project",
    })
