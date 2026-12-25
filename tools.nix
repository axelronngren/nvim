# Tools the Lua tree's plugins shell out to or expect on PATH.
#
# Strictly editor-coupled:
#   - basedpyright, ruff, lua-language-server, nil, rust-analyzer
#       used by LSP (lsp.lua: vim.lsp.config/enable)
#   - stylua
#       used as a formatter via null-ls-style hooks (lsp.lua: format-on-save)
#   - ripgrep
#       fzf-lua live_grep default backend
#   - fd
#       fzf-lua files default backend (silent miss if absent — falls back
#       to find); add it so the fast path is available
{ pkgs }: [
  pkgs.basedpyright
  pkgs.ruff
  pkgs.lua-language-server
  pkgs.nil
  pkgs.rust-analyzer
  pkgs.stylua
  pkgs.ripgrep
  pkgs.fd
  pkgs.lazygit
  pkgs.postgresql
  pkgs.sqlite
]
