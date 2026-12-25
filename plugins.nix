{ pkgs }: [
  # nvim-treesitter with the 17 parsers used by the Lua tree (must be the
  # first entry — its .so files reference each other and order matters).
  (pkgs.vimPlugins.nvim-treesitter.withPlugins (p: [
    p.vim
    p.vimdoc
    p.rust
    p.c
    p.cpp
    p.go
    p.html
    p.css
    p.javascript
    p.json
    p.lua
    p.markdown
    p.markdown_inline
    p.python
    p.typescript
    p.vue
    p.svelte
    p.bash
  ]))

  # Consumed by lua/theme.lua when noctalia's generated lua/matugen.lua
  # exists; without noctalia the theme falls back to retrobox.
  pkgs.vimPlugins.base16-nvim
  pkgs.vimPlugins.nvim-lspconfig
  pkgs.vimPlugins.nvim-tree-lua
  pkgs.vimPlugins.fzf-lua
  pkgs.vimPlugins.mini-nvim
  pkgs.vimPlugins.gitsigns-nvim
  pkgs.vimPlugins.blink-cmp
  pkgs.vimPlugins.luasnip
  pkgs.vimPlugins.which-key-nvim
  pkgs.vimPlugins.render-markdown-nvim
  pkgs.vimPlugins.markdown-preview-nvim
  pkgs.vimPlugins.snacks-nvim
  pkgs.vimPlugins.bufferline-nvim
  pkgs.vimPlugins.vim-nix
  pkgs.vimPlugins.grug-far-nvim
  pkgs.vimPlugins.vim-dadbod
  pkgs.vimPlugins.vim-dadbod-ui
  pkgs.vimPlugins.vim-dadbod-completion
]
