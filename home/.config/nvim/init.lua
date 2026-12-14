-- Disable built-in file explorer
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- Leader keys
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"

-- Editor configuration
require("config.options")
require("config.autocmds")
require("config.keymaps")
require("config.commands")

-- Plugin manager
require("config.lazy")

-- Allow Mouse
vim.opt.mouse = "a"
