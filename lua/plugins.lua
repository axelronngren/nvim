
-- ============================================================================
-- BUFFERLINE
-- ============================================================================
require("bufferline").setup({
  options = {
    separator_style = "thin",
    show_buffer_close_icons = false,
    show_close_icon = false,
    always_show_bufferline = true,
    offsets = {
      {
        filetype  = "NvimTree",
        text      = "",
        separator = false,
      },
    },
  },
})

-- ============================================================================
-- NVIM-TREE
-- ============================================================================
require("nvim-tree").setup({
  view = {
    width = 35,
    side = "left",
  },
  filters = {
    dotfiles = false,
  },
  renderer = {
    group_empty = true,
    icons = {
      git_placement = "after",
    },
  },
  git = {
    enable = true,
  },
  diagnostics = {
    enable = true,
  },
})

vim.keymap.set("n", "<leader>e", function()
  require("nvim-tree.api").tree.toggle()
end, { desc = "Toggle NvimTree" })

-- ============================================================================
-- FZF-LUA
-- ============================================================================
require("fzf-lua").setup({
  winopts = {
    preview = {
      border = "rounded",
    },
  },
  fzf_colors = {
    ["fg"]      = { "fg", "FzfLuaNormal" },
    ["bg"]      = { "bg", "Normal" },
    ["hl"]      = { "fg", "Statement" },
    ["fg+"]     = { "fg", "FzfLuaCursorLine" },
    ["bg+"]     = { "bg", "FzfLuaCursorLine" },
    ["hl+"]     = { "fg", "Statement" },
    ["info"]    = { "fg", "PreProc" },
    ["prompt"]  = { "fg", "StatusLine" },
    ["pointer"] = { "fg", "CursorLineNr" },
    ["marker"]  = { "fg", "CursorLineNr" },
    ["border"]  = { "fg", "FzfLuaBorder" },
    ["header"]  = { "fg", "Comment" },
  },
  keymap = {
    fzf = {
      ["esc"] = "abort",
    },
  },
})

vim.keymap.set("n", "<leader>ff", function()
  require("fzf-lua").files()
end, { desc = "FZF Files" })
vim.keymap.set("n", "<leader>fg", function()
  require("fzf-lua").live_grep()
end, { desc = "FZF Live Grep" })
vim.keymap.set("n", "<leader>fb", function()
  require("fzf-lua").buffers()
end, { desc = "FZF Buffers" })
vim.keymap.set("n", "<leader>fh", function()
  require("fzf-lua").help_tags()
end, { desc = "FZF Help Tags" })
vim.keymap.set("n", "<leader>fx", function()
  require("fzf-lua").diagnostics_document()
end, { desc = "FZF Diagnostics Document" })
vim.keymap.set("n", "<leader>fX", function()
  require("fzf-lua").diagnostics_workspace()
end, { desc = "FZF Diagnostics Workspace" })

-- ============================================================================
-- MINI.NVIM
-- ============================================================================
require("mini.ai").setup({})
require("mini.comment").setup({})
require("mini.move").setup({})
require("mini.surround").setup({})
require("mini.cursorword").setup({})
require("mini.indentscope").setup({})
require("mini.pairs").setup({})
require("mini.trailspace").setup({})
require("mini.bufremove").setup({})
require("mini.notify").setup({})

-- ============================================================================
-- SMART QUIT
-- ============================================================================
local function smart_quit()
  local cur = vim.api.nvim_get_current_buf()
  local other_buf = nil
  for _, b in ipairs(vim.api.nvim_list_bufs()) do
    if b ~= cur
      and vim.api.nvim_buf_is_loaded(b)
      and vim.bo[b].buftype == ""
      and vim.api.nvim_buf_get_name(b) ~= ""
    then
      other_buf = b
      break
    end
  end
  if other_buf then
    vim.api.nvim_win_set_buf(0, other_buf)
    require("mini.bufremove").delete(cur)
  else
    vim.cmd("qa")
  end
end

vim.api.nvim_create_user_command("Q", smart_quit, {})
vim.cmd([[cnoreabbrev <expr> q (getcmdtype() == ':' && getcmdline() ==# 'q') ? 'Q' : 'q']])
vim.keymap.set("n", "<leader>q", smart_quit, { desc = "Close current buffer" })
require("mini.icons").setup({})

-- ============================================================================
-- GITSIGNS
-- ============================================================================
require("gitsigns").setup({
  signs = {
    add          = { text = "\u{2590}" },
    change       = { text = "\u{2590}" },
    delete       = { text = "\u{2590}" },
    topdelete    = { text = "\u{25e6}" },
    changedelete = { text = "\u{25cf}" },
    untracked    = { text = "\u{25cb}" },
  },
  signcolumn = true,
  current_line_blame = false,
})

vim.keymap.set("n", "]h", function()
  require("gitsigns").next_hunk()
end, { desc = "Next git hunk" })
vim.keymap.set("n", "[h", function()
  require("gitsigns").prev_hunk()
end, { desc = "Previous git hunk" })
vim.keymap.set("n", "<leader>hs", function()
  require("gitsigns").stage_hunk()
end, { desc = "Stage hunk" })
vim.keymap.set("n", "<leader>hr", function()
  require("gitsigns").reset_hunk()
end, { desc = "Reset hunk" })
vim.keymap.set("n", "<leader>hp", function()
  require("gitsigns").preview_hunk()
end, { desc = "Preview hunk" })
vim.keymap.set("n", "<leader>hb", function()
  require("gitsigns").blame_line({ full = true })
end, { desc = "Blame line" })
vim.keymap.set("n", "<leader>hB", function()
  require("gitsigns").toggle_current_line_blame()
end, { desc = "Toggle inline blame" })
vim.keymap.set("n", "<leader>hd", function()
  require("gitsigns").diffthis()
end, { desc = "Diff this" })

-- ============================================================================
-- WHICH-KEY
-- ============================================================================
require("which-key").setup({})

-- ============================================================================
-- RENDER-MARKDOWN
-- ============================================================================
require("render-markdown").setup({
  render_modes = { "n", "c", "t" },
  heading = { sign = false },
  code = { sign = false },
})

-- ============================================================================
-- MARKDOWN-PREVIEW
-- ============================================================================
vim.keymap.set("n", "<leader>mp", "<cmd>MarkdownPreviewToggle<cr>", { desc = "Toggle Markdown Preview" })

