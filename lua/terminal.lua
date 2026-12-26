local augroup = require("augroup")

-- Go to the open terminal, or open one below the code with Vim's own command
vim.keymap.set("n", "<leader>t", function()
  for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
    if vim.bo[vim.api.nvim_win_get_buf(win)].buftype == "terminal" then
      vim.api.nvim_set_current_win(win)
      return
    end
  end
  vim.cmd("bot term")
end, { desc = "Terminal" })

-- Runs when a terminal opens. Floating windows, such as the finder, are skipped.
vim.api.nvim_create_autocmd("TermOpen", {
  group = augroup,
  desc = "Set up the terminal window",
  callback = function()
    if vim.api.nvim_win_get_config(0).relative ~= "" then
      return
    end
    if vim.fn.winnr("$") > 1 then
      vim.cmd("resize 12")
      vim.opt_local.winfixheight = true -- keep that height when the tree opens
    end
    vim.bo.buflisted = false -- keep it out of :bn, :bp and the top row
    vim.opt_local.number = false
    vim.opt_local.relativenumber = false
    vim.opt_local.cursorline = false
    vim.opt_local.colorcolumn = ""
    vim.opt_local.signcolumn = "no"
    vim.cmd("startinsert")
  end,
})

-- Start typing right away when moving back into the terminal
vim.api.nvim_create_autocmd("WinEnter", {
  group = augroup,
  desc = "Type directly in the terminal",
  callback = function()
    if vim.bo.buftype == "terminal" then
      vim.cmd("startinsert")
    end
  end,
})

-- Let Ctrl-w leave the terminal, as it does in Vim
vim.keymap.set("t", "<C-w>", "<C-\\><C-n><C-w>", { desc = "Window keys" })
