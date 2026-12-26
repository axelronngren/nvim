-- Leader must be set before any plugin loads
vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("augroup")
require("options")
require("theme")
require("keymaps")
require("autocmds")
require("plugins")
-- require("lsp")
require("terminal")
