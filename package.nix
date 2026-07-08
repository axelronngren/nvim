{
  lib,
  stdenvNoCC,
  makeWrapper,
  neovim-unwrapped,
  wrapNeovimUnstable,
  plugins,
  tools,
  lua,
}:

let
  # The Lua tree lives at ./lua in the repo. The wrapper places it on
  # nvim's runtimepath as a synthetic plugin: a derivation with a
  # `lua/` subdir that contains config.lua, plugins.lua, etc. Once on
  # rtp, `require("config")` resolves to <rtp>/lua/config.lua and the
  # whole tree loads as one require-graph.
  luaTree = stdenvNoCC.mkDerivation {
    pname = "nvim-lua-tree";
    version = "0.1.0";
    src = ./lua;
    dontStrip = true;
    installPhase = ''
      mkdir -p $out/lua
      cp -r . $out/lua
    '';
  };

  # nvim-treesitter is the first plugin in plugins.nix and references
  # its own .so files at runtime — but in this nixpkgs version the
  # grammar .so files are placed in <plugin>/parser/ and referenced
  # via rtp, so order does not matter in practice. Kept the explicit
  # "first" comment in plugins.nix for readability.
  pluginList = plugins ++ [ luaTree ];

  # The wrapper already exposes the nvim binary at $out/bin/nvim.
  # We need the editor-coupled tools (rg, fd, basedpyright, ...) on
  # PATH for the plugins that shell out — fzf-lua in particular uses
  # rg and fd when their respective actions are invoked.
  nvim = wrapNeovimUnstable neovim-unwrapped {
    plugins = pluginList;
    luaRcContent = ''
      -- Prepend the local Lua tree to runtimepath; the wrapper places
      -- the luaTree derivation on rtp, but we want a deterministic
      -- load order (tree first, then plugins).
      vim.opt.runtimepath:prepend("${luaTree}")
      -- Bootstrap: load config.lua, which require()'s the rest.
      require("config")
    '';
    wrapperArgs = [
      "--suffix"
      "PATH"
      ":"
      (lib.makeBinPath tools)
    ];
    withRuby = false;
    withPython3 = false;
    withNodeJs = false;
    withPerl = false;
  };
in
nvim
