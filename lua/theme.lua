vim.opt.termguicolors = true
vim.cmd.colorscheme("retrobox")

-- ============================================================================
-- ARSENAL PALETTE
-- ============================================================================
local arsenal = {
  red      = "#c0392b",
  dark_red = "#7a1a1a",
  cream    = "#f5f0e8",
  beige    = "#d4c8b8",
  muted    = "#8b4030",
  text     = "#1a1a1a",
}

-- ============================================================================
-- TRANSPARENCY
-- ============================================================================
local transparent_groups = {
  "Normal",
  "NormalNC",
  "EndOfBuffer",
  "NormalFloat",
  "FloatBorder",
  "SignColumn",
  "StatusLine",
  "StatusLineNC",
  "TabLine",
  "TabLineFill",
  "TabLineSel",
  "ColorColumn",
}
for _, g in ipairs(transparent_groups) do
  vim.api.nvim_set_hl(0, g, { bg = "none" })
end

-- ============================================================================
-- NVIMTREE
-- ============================================================================
vim.api.nvim_set_hl(0, "NvimTreeNormal",           { bg = "none" })
vim.api.nvim_set_hl(0, "NvimTreeNormalNC",         { bg = "none" })
vim.api.nvim_set_hl(0, "NvimTreeSignColumn",       { bg = "none" })
vim.api.nvim_set_hl(0, "NvimTreeEndOfBuffer",      { bg = "none" })
vim.api.nvim_set_hl(0, "NvimTreeWinSeparator",     { fg = "#2a2a2a", bg = "none" })
vim.api.nvim_set_hl(0, "NvimTreeFileName",         { fg = arsenal.cream })
vim.api.nvim_set_hl(0, "NvimTreeFolderName",       { fg = arsenal.red, bold = true })
vim.api.nvim_set_hl(0, "NvimTreeOpenedFolderName", { fg = arsenal.red, bold = true })
vim.api.nvim_set_hl(0, "NvimTreeEmptyFolderName",  { fg = arsenal.muted })
vim.api.nvim_set_hl(0, "NvimTreeRootFolder",       { fg = arsenal.red, bold = true })
vim.api.nvim_set_hl(0, "NvimTreeGitDirty",         { fg = arsenal.muted })
vim.api.nvim_set_hl(0, "NvimTreeGitNew",           { fg = arsenal.red })
vim.api.nvim_set_hl(0, "NvimTreeIndentMarker",     { fg = arsenal.muted })
vim.api.nvim_set_hl(0, "NvimTreeFolderIcon",       { fg = arsenal.red })

-- ============================================================================
-- STATUSLINE / CURSOR
-- ============================================================================
vim.api.nvim_set_hl(0, "CursorLine",     { bg = arsenal.beige })
vim.api.nvim_set_hl(0, "CursorLineNr",   { fg = arsenal.red, bold = true })
vim.api.nvim_set_hl(0, "StatusLine",     { fg = arsenal.red, bg = "none" })
vim.api.nvim_set_hl(0, "StatusLineNC",   { fg = arsenal.muted, bg = "none" })
vim.api.nvim_set_hl(0, "StatusLineBold", { fg = arsenal.red, bg = "none", bold = true })

-- ============================================================================
-- SELECTION & SEARCH
-- ============================================================================
vim.api.nvim_set_hl(0, "Visual",    { bg = arsenal.dark_red, fg = arsenal.cream })
vim.api.nvim_set_hl(0, "VisualNOS", { bg = arsenal.dark_red, fg = arsenal.cream })
vim.api.nvim_set_hl(0, "Search",    { bg = arsenal.red, fg = arsenal.cream })
vim.api.nvim_set_hl(0, "IncSearch", { bg = arsenal.cream, fg = arsenal.dark_red, bold = true })
vim.api.nvim_set_hl(0, "CurSearch", { bg = arsenal.cream, fg = arsenal.dark_red, bold = true })
vim.api.nvim_set_hl(0, "Cursor",    { fg = arsenal.cream, bg = arsenal.red })

-- ============================================================================
-- YANK BLINK
-- ============================================================================
vim.api.nvim_set_hl(0, "YankHighlight", { bg = arsenal.red, fg = arsenal.cream })
vim.api.nvim_create_autocmd("TextYankPost", {
  callback = function()
    vim.hl.on_yank({ higroup = "YankHighlight", timeout = 200 })
  end,
})

-- ============================================================================
-- FZF-LUA
-- ============================================================================
vim.api.nvim_set_hl(0, "FzfLuaNormal",        { fg = arsenal.text, bg = "none" })
vim.api.nvim_set_hl(0, "FzfLuaBorder",        { fg = arsenal.red, bg = "none" })
vim.api.nvim_set_hl(0, "FzfLuaCursorLine",    { bg = arsenal.red, fg = arsenal.cream })
vim.api.nvim_set_hl(0, "FzfLuaSearch",        { fg = arsenal.red, bold = true })
vim.api.nvim_set_hl(0, "FzfLuaPreviewNormal", { fg = arsenal.text, bg = "none" })

-- ============================================================================
-- BUFFERLINE
-- ============================================================================
-- Inactive tabs and fill area use beige bg (distinct from cream content area).
-- Active tab uses red bg with cream text.
vim.api.nvim_set_hl(0, "BufferLineFill",               { bg = arsenal.beige })
vim.api.nvim_set_hl(0, "BufferLineBackground",          { fg = arsenal.text,   bg = arsenal.beige })
vim.api.nvim_set_hl(0, "BufferLineBufferSelected",      { fg = arsenal.cream,  bg = arsenal.red,   bold = true })
vim.api.nvim_set_hl(0, "BufferLineBufferVisible",       { fg = arsenal.text,   bg = arsenal.beige })
vim.api.nvim_set_hl(0, "BufferLineSeparator",           { fg = arsenal.muted,  bg = arsenal.beige })
vim.api.nvim_set_hl(0, "BufferLineSeparatorSelected",   { fg = arsenal.cream,  bg = arsenal.red })
vim.api.nvim_set_hl(0, "BufferLineSeparatorVisible",    { fg = arsenal.muted,  bg = arsenal.beige })
vim.api.nvim_set_hl(0, "BufferLineModified",            { fg = arsenal.muted,  bg = arsenal.beige })
vim.api.nvim_set_hl(0, "BufferLineModifiedSelected",    { fg = arsenal.cream,  bg = arsenal.red })
vim.api.nvim_set_hl(0, "BufferLineTab",                 { fg = arsenal.text,   bg = arsenal.beige })
vim.api.nvim_set_hl(0, "BufferLineTabSelected",         { fg = arsenal.cream,  bg = arsenal.red,   bold = true })
vim.api.nvim_set_hl(0, "BufferLineTabSeparator",        { fg = arsenal.muted,  bg = arsenal.beige })
vim.api.nvim_set_hl(0, "BufferLineTabSeparatorSelected",{ fg = arsenal.cream,  bg = arsenal.red })
vim.api.nvim_set_hl(0, "BufferLineOffsetSeparator",     { fg = arsenal.muted,  bg = arsenal.beige })

return arsenal
