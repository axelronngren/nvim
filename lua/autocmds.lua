local augroup = require("augroup")

vim.api.nvim_create_autocmd("BufReadPost", {
  group = augroup,
  desc = "Restore last cursor position",
  callback = function()
    if vim.o.diff then
      return
    end
    local last_pos = vim.api.nvim_buf_get_mark(0, '"')
    local last_line = vim.api.nvim_buf_line_count(0)
    local row = last_pos[1]
    if row < 1 or row > last_line then
      return
    end
    pcall(vim.api.nvim_win_set_cursor, 0, last_pos)
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  group = augroup,
  pattern = { "markdown", "text", "gitcommit" },
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
    vim.opt_local.spell = true
  end,
})

vim.api.nvim_create_autocmd("WinClosed", {
  group = augroup,
  callback = function()
    vim.schedule(function()
      local non_float = vim.tbl_filter(function(w)
        return vim.api.nvim_win_is_valid(w)
          and vim.api.nvim_win_get_config(w).relative == ""
      end, vim.api.nvim_list_wins())
      if #non_float ~= 1 then return end
      local remaining_buf = vim.api.nvim_win_get_buf(non_float[1])
      if vim.bo[remaining_buf].filetype ~= "NvimTree" then return end
      vim.cmd("quit")
    end)
  end,
})

vim.api.nvim_create_autocmd({ "BufLeave", "FocusLost" }, {
  group = augroup,
  callback = function(args)
    if vim.bo[args.buf].modified
      and vim.bo[args.buf].buftype == ""
      and vim.api.nvim_buf_get_name(args.buf) ~= ""
    then
      vim.api.nvim_buf_call(args.buf, function()
        vim.cmd("silent! write")
      end)
    end
  end,
})
