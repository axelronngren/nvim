{ pkgs }: [
  # Code colours, one parser per language
  (pkgs.vimPlugins.nvim-treesitter.withPlugins (p: [
    p.python
    p.nix
    p.lua
    p.sql
    p.bash
    p.json
    p.yaml
    p.toml
    p.markdown
    p.markdown_inline
    p.vim
    p.vimdoc
  ]))

  pkgs.vimPlugins.nvim-lspconfig # language servers
  pkgs.vimPlugins.blink-cmp # suggestions while typing
  pkgs.vimPlugins.vim-nix # indentation for Nix
  pkgs.vimPlugins.fzf-lua # finder
  pkgs.vimPlugins.nvim-tree-lua # file tree
  pkgs.vimPlugins.bufferline-nvim # open files at the top
  pkgs.vimPlugins.mini-nvim # theme, icons, pairs, status line, block line
  pkgs.vimPlugins.gitsigns-nvim # git changes
  pkgs.vimPlugins.which-key-nvim # key hints
  pkgs.vimPlugins.render-markdown-nvim # nicer Markdown

  # Databases
  pkgs.vimPlugins.vim-dadbod
  pkgs.vimPlugins.vim-dadbod-ui
  pkgs.vimPlugins.vim-dadbod-completion
]
