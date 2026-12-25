-- Display
vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.signcolumn = "yes" -- always shown, so text doesn't jump when a sign appears
vim.opt.colorcolumn = "100"
vim.opt.wrap = false
vim.opt.scrolloff = 10
vim.opt.sidescrolloff = 10
vim.opt.showmatch = true
vim.opt.showmode = false -- the status line already shows the mode
vim.opt.fillchars = { eob = " " } -- hide the ~ after the end of the file
vim.opt.guicursor = "n-v-c:block,i-ci-ve:block,r-cr:hor20,o:hor50,a:blinkwait700-blinkoff400-blinkon250-Cursor/lCursor,sm:block-blinkwait175-blinkoff150-blinkon175"
vim.opt.winborder = "rounded"

-- Indentation
vim.opt.tabstop = 2
vim.opt.shiftwidth = 2
vim.opt.softtabstop = 2
vim.opt.expandtab = true
vim.opt.smartindent = true

-- Search
vim.opt.ignorecase = true
vim.opt.smartcase = true -- a capital letter makes the search case-sensitive

-- Completion and command line
vim.opt.completeopt = "menuone,noinsert,noselect"
vim.opt.pumheight = 10
vim.opt.pumblend = 10
vim.opt.wildmode = "longest:full,full"

-- Files and undo
vim.opt.writebackup = false
vim.opt.swapfile = false
vim.opt.undofile = true -- undo still works after closing a file

-- Splits, folds and diffs
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt.foldlevel = 99 -- open files with everything unfolded

-- Mouse, clipboard and words
vim.opt.mouse = "a"
vim.opt.clipboard:append("unnamedplus") -- yank and paste use the system clipboard

-- Timing and performance
vim.opt.updatetime = 300
vim.opt.timeoutlen = 500 -- how long Neovim waits for the next key in a mapping
vim.opt.ttimeoutlen = 0
vim.opt.synmaxcol = 300

