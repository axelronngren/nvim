vim.opt.termguicolors = true
vim.opt.background = "dark"

-- The palette. A machine can replace any of these through vim.g.palette.
local p = vim.tbl_extend("force", {
  ["steel-crown"] = "#120F22",
  ["aperol-spritz"] = "#BD651E",
  ["buff-cream"] = "#EFE4C9",
  ["warm-tan"] = "#A59065",
  ["slate-feather"] = "#96979F",
  ["open-sky"] = "#61A1FD",
  ["navy-panel"] = "#1C1830",
  ["navy-hover"] = "#26213C",
  ["outline-grey"] = "#4F4A5E",
  ["sky-bright"] = "#8AB9FF",
  ["paper-white"] = "#FBF6EB",

  -- Extra colours for code
  ["bright-orange"] = "#D9803A",
  ["signal-red"] = "#E5484D",
  ["amber"] = "#E0B050",
  ["soft-green"] = "#8FAE6B",
  ["line-grey"] = "#6F6A80",
}, vim.g.palette or {})

-- mini.base16 turns 16 colours into a full theme, plugins included
require("mini.base16").setup({
  palette = {
    base00 = p["steel-crown"],   -- background
    base01 = p["navy-panel"],    -- status line, popups
    base02 = p["navy-hover"],    -- selection
    base03 = p["slate-feather"], -- comments
    base04 = p["slate-feather"], -- quiet text
    base05 = p["buff-cream"],    -- text
    base06 = p["buff-cream"],
    base07 = p["paper-white"],
    base08 = p["signal-red"],    -- errors, removed lines
    base09 = p["bright-orange"], -- numbers, constants
    base0A = p["sky-bright"],    -- types, search
    base0B = p["warm-tan"],      -- strings
    base0C = p["sky-bright"],    -- special characters
    base0D = p["open-sky"],      -- functions
    base0E = p["bright-orange"], -- keywords
    base0F = p["slate-feather"], -- brackets and commas
  },
})

local function hl(group, spec)
  vim.api.nvim_set_hl(0, group, spec)
end
hl("Identifier", { fg = p["buff-cream"] })
hl("@variable", { fg = p["buff-cream"] })
hl("Comment", { fg = p["slate-feather"], italic = true })
hl("LineNr", { fg = p["line-grey"] })
hl("LineNrAbove", { fg = p["line-grey"] })
hl("LineNrBelow", { fg = p["line-grey"] })
hl("SignColumn", {})
hl("CursorLineNr", { fg = p["bright-orange"], bold = true })
hl("WinSeparator", { fg = p["outline-grey"] })
hl("FloatBorder", { fg = p["outline-grey"], bg = p["navy-panel"] })

hl("@keyword.return", { link = "Keyword" })

-- Warnings in amber, so they don't look like keywords
for _, group in ipairs({ "DiagnosticWarn", "DiagnosticVirtualTextWarn", "DiagnosticSignWarn", "DiagnosticFloatingWarn" }) do
  hl(group, { fg = p["amber"] })
end
hl("DiagnosticUnderlineWarn", { underline = true, sp = p["amber"] })

-- Git: green for added, blue for changed, red for removed
for group, colour in pairs({ Added = "soft-green", Changed = "open-sky", Removed = "signal-red" }) do
  hl(group, { fg = p[colour] })
end
hl("GitSignsAdd", { fg = p["soft-green"] })
hl("GitSignsChange", { fg = p["open-sky"] })
hl("GitSignsDelete", { fg = p["signal-red"] })

-- Briefly highlight the text you just yanked
vim.api.nvim_create_autocmd("TextYankPost", {
  group = require("augroup"),
  desc = "Highlight yanked text",
  callback = function()
    vim.hl.hl_op({ timeout = 200 })
  end,
})
