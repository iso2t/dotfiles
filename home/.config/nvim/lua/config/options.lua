-- Syntax highlighting
vim.cmd("syntax on")

-- Line numbers
vim.opt.number = true
--vim.opt.relativenumber = true

-- System clipboard
vim.opt.clipboard = "unnamedplus"

-- Smart search
vim.opt.ignorecase = true
vim.opt.smartcase = true
vim.opt.incsearch = true

-- Scrolling
vim.opt.scrolloff = 999

-- Default indentation
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true

-- Visual helpers
vim.opt.cursorline = true
vim.opt.termguicolors = true
vim.opt.background = "dark"

-- Persistent undo history
vim.opt.undofile = true

-- Mouse support
vim.opt.mouse = "a"

-- Horizontal scrolling
vim.opt.sidescrolloff = 8

-- Highlight matching brackets
vim.opt.showmatch = true

-- Reserve space for Git and diagnostic indicators
vim.opt.signcolumn = "yes"

-- Split directions
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Disable line wrapping
vim.opt.wrap = false

-- Preview search and replace
vim.opt.inccommand = "split"

-- Reload externally modified files
vim.opt.autoread = true

-- Highlight search results
vim.opt.hlsearch = true

-- Display language server diagnostics
vim.diagnostic.config({
    virtual_text = true,
    signs = true,
    underline = true,
    update_in_insert = true,
    severity_sort = true,
})

-- Indentation
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.autoindent = true
vim.opt.smartindent = true
