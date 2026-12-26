local augroup = require("augroup")

-- Autosave, so a coding agent always sees the latest text.
vim.api.nvim_create_autocmd({ "BufLeave", "FocusLost" }, {
  group = augroup,
  desc = "Autosave",
  command = "silent! wall",
})

-- Wrap long lines in text files, but not in code
vim.api.nvim_create_autocmd("FileType", {
  group = augroup,
  pattern = { "markdown", "text", "gitcommit" },
  desc = "Wrap long lines in text files",
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true -- break between words
  end,
})

-- More exact code colours. pcall skips languages without a parser,
-- and those keep the standard colours.
vim.api.nvim_create_autocmd("FileType", {
  group = augroup,
  desc = "Better colours",
  callback = function()
    pcall(vim.treesitter.start)
  end,
})
