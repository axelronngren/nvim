# Programs the plugins and language servers need
{ pkgs }: [
  # Language servers. nil brings its own formatter for Nix.
  pkgs.basedpyright
  pkgs.ruff
  pkgs.nil
  pkgs.lua-language-server
  pkgs.postgres-language-server

  # Used by the finder
  pkgs.ripgrep
  pkgs.fd

  # Used by dadbod
  pkgs.postgresql
]
