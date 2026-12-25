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
require("mini.icons").setup({})
require("mini.statusline").setup({})
require("mini.jump2d").setup({})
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

-- ============================================================================
-- LAZYGIT
-- ============================================================================
vim.keymap.set("n", "<leader>gg", function()
  require("snacks").lazygit({
    win = { keys = { term_normal = { "<esc>", "<esc>", mode = "t" } } },
  })
end, { desc = "Open Lazygit" })

-- ============================================================================
-- GRUG-FAR
-- ============================================================================
require("grug-far").setup({})

vim.keymap.set("n", "<leader>sr", function()
  require("grug-far").open()
end, { desc = "Search and replace in project" })
vim.keymap.set("x", "<leader>sr", function()
  require("grug-far").with_visual_selection()
end, { desc = "Search and replace selection" })

-- ============================================================================
-- DADBOD
-- ============================================================================

vim.g.db_ui_execute_on_save = 0 -- run queries with <leader>S, never by saving
vim.g.db_ui_use_nerd_fonts = 1

vim.keymap.set("n", "<leader>od", "<cmd>DBUIToggle<CR>", { desc = "Open database sidebar" })
