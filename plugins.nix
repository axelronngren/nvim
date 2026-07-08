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
]
