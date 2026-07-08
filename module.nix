# Home Manager module for the nvim config.
#
# Usage:
#   { inputs, ... }: {
#     imports = [ inputs.nvim-config.homeModules.default ];
#     nvim = {
#       enable = true;
#       # optional: override the Lua tree location (default: ./lua relative
#       # to the flake's repo root). Use mkOutOfStoreSymlink to point at
#       # an out-of-store working tree for live editing.
#       # luaSource = "/path/to/lua";
#     };
#   }
#
# The module installs:
#   - nvim with the pinned plugin list (plugins.nix)
#   - the editor-coupled tools (tools.nix) on PATH via extraPackages
#   - the Lua tree as ~/.config/nvim/lua/ via xdg.configFile
#   - `initLua = 'require("config")'` as the bootstrap
#
# LSPs/formatters/grep tools are NOT in this module's home.packages
# (they are shell tools, not editor-internal). The standalone package
# in this flake's `default` puts them on PATH inside the wrapper.
{ config, lib, pkgs, ... }:

let
  cfg = config.nvim;
  plugins = import ./plugins.nix { inherit pkgs; };
  tools = import ./tools.nix { inherit pkgs; };
in
{
  options.nvim = {
    enable = lib.mkEnableOption "this nvim configuration";

    luaSource = lib.mkOption {
      type = lib.types.path;
      default = ./lua;
      defaultText = lib.literalExpression "./lua";
      description = ''
        Path to the Lua tree to install at ~/.config/nvim/lua/.
        Override with mkOutOfStoreSymlink to point at an out-of-store
        working tree for live editing.
      '';
    };
  };

  config = lib.mkIf cfg.enable {
    programs.neovim = {
      enable = true;
      defaultEditor = true;
      viAlias = true;
      vimAlias = true;
      withRuby = false;
      withPython3 = false;
      plugins = plugins;
      initLua = ''
        require("config")
      '';
    };

    xdg.configFile."nvim/lua".source = cfg.luaSource;

    # Tools the plugins shell out to (rg, fd, stylua, the LSPs).
    # Shell-wide so they're available outside the editor too.
    home.packages = tools;

    # Clipboard integration for Wayland (wl-copy / wl-paste).
    home.packages = [ pkgs.wl-clipboard ];
  };
}
