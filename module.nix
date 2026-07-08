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
#   - nvim with the pinned plugin list (plugins.nix) — via programs.neovim
#   - the Lua tree as ~/.config/nvim/lua/ via xdg.configFile
#   - `initLua = 'require("config")'` as the bootstrap
#   - wl-clipboard for system clipboard
#
# Tool placement (deliberate):
#   The 8 editor-coupled tools (rg, fd, stylua, the 5 LSPs) are
#   added to `home.packages` here, i.e. SHELL-WIDE on the host.
#   This is a deliberate choice: rg and fd are general shell tools
#   used outside the editor (tig, scripts, manual find/grep), and
#   hoisting the LSPs to shell PATH lets `nvim -d` style invocations
#   and `LSP=` env-var overrides resolve them consistently. The
#   editor-scoped PATH (tools available ONLY inside the nvim
#   process, so a `nix run github:.../nvim` on a non-Nix host
#   still finds them) is what `packages.default` in this flake
#   produces — see package.nix for that path.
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

    # Tools the plugins shell out to (rg, fd, stylua, the LSPs),
    # plus clipboard integration for Wayland. Shell-wide so they're
    # available outside the editor too.
    home.packages = tools ++ [ pkgs.wl-clipboard ];
  };
}
