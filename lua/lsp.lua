-- basedpyright and ruff: Python, nil_ls: Nix, lua_ls: Lua, postgres_lsp: PostgreSQL
vim.lsp.config("lua_ls", {
  settings = { Lua = { workspace = { library = { vim.env.VIMRUNTIME } } } }, -- know Neovim's own functions
})
vim.lsp.enable({ "basedpyright", "ruff", "nil_ls", "lua_ls", "postgres_lsp" })

-- Format the file when I save it with :w
vim.api.nvim_create_autocmd("BufWritePre", {
  group = require("augroup"),
  desc = "Format on save",
  callback = function(args)
    if #vim.lsp.get_clients({ bufnr = args.buf, method = "textDocument/formatting" }) > 0 then
      vim.lsp.buf.format({ bufnr = args.buf, timeout_ms = 2000 })
    end
  end,
})

-- Suggestions while typing, with Vim's keys: Ctrl-n, Ctrl-p, Ctrl-y and Ctrl-e
require("blink.cmp").setup({
  completion = {
    documentation = { auto_show = true },   -- explain the chosen one
    accept = { resolve_timeout_ms = 2000 }, -- wait for the import line
  },
  signature = { enabled = true },           -- show a function's arguments after "("
  sources = {
    per_filetype = { sql = { "lsp", "dadbod", "buffer" } },
    providers = {
      dadbod = { name = "Dadbod", module = "vim_dadbod_completion.blink" },
    },
  },
})

vim.diagnostic.config({ virtual_text = true }) -- show the error text on the line
