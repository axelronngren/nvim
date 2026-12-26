-- Display
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.wrap = false
vim.opt.colorcolumn = "89" -- ruff's limit is 88
vim.opt.scrolloff = 10
vim.opt.sidescrolloff = 10
vim.opt.showmode = false          -- the status line plugin already shows the mode
vim.opt.signcolumn = "yes"        -- always leave room for the marks
vim.opt.laststatus = 3            -- one status line for the whole window
vim.opt.fillchars = { eob = " " } -- hide the ~ after the end of the file

-- Indentation (defaults: a filetype can override these, e.g. Python uses 4)
vim.opt.expandtab = true -- spaces instead of tab characters
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
-- Python: indent 4 spaces inside brackets, and line up the closing bracket with the start
vim.g.python_indent = {
  open_paren = "shiftwidth()",
  closed_paren_align_last_line = false,
}

-- Files
vim.opt.undofile = true -- undo still works after closing a file

-- Clipboard
vim.opt.clipboard = "unnamedplus" -- y and p use the system clipboard

-- Folding
vim.opt.foldmethod = "indent"
vim.opt.foldlevel = 99 -- files open with everything visible
