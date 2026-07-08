# nvim — standalone flake

A self-contained nvim configuration: Lua tree, nixpkgs-pinned plugins,
and a Home Manager module. Two usage modes:

## 1. Standalone (no host config required)

```bash
# One-shot:
nix run github:yourname/nvim

# Persistent in your user profile:
nix profile install github:yourname/nvim
nvim
```

The standalone package wraps nvim with the plugin list (pinned via
nixpkgs), the Lua tree placed on `runtimepath`, and the editor-coupled
tools (ripgrep, fd, stylua, the LSPs) on PATH. ~150MB closure.

To customize the Lua tree without rebuilding: edit the files under
`./lua/` and the change is picked up on the next `nix run` because the
tree is sourced from the repo working copy at build time.

## 2. Home Manager import

Add this flake to your inputs and import the module:

```nix
{
  inputs.nvim-config.url = "github:yourname/nvim";

  outputs = { nixpkgs, home-manager, nvim-config, ... }:
    {
      homeConfigurations.you = home-manager.lib.homeManagerConfiguration {
        modules = [
          nvim-config.homeModules.default
          ({ ... }: {
            nvim.enable = true;
          })
        ];
      };
    };
}
```

What the module does:

- Installs nvim with the plugin list at `programs.neovim.plugins`
- Wires `initLua = 'require("config")'` as the bootstrap
- Drops the Lua tree at `~/.config/nvim/lua/`
- Adds the editor-coupled tools to `home.packages`

### Live-editing the Lua tree

Default behavior copies `./lua` into `~/.config/nvim/lua/` at HM
activation time. For live editing, override `luaSource` with an
out-of-store symlink:

```nix
nvim = {
  enable = true;
  luaSource = config.lib.file.mkOutOfStoreSymlink
    "${config.home.homeDirectory}/Projects/nvim/lua";
};
```

Changes to the working tree are picked up on the next nvim start
(no `nixos-rebuild` needed).

## Layout

```
flake.nix       — outputs (packages.default, homeModules.default)
package.nix     — wrapper: nvim + plugins + Lua tree on rtp + tools on PATH
module.nix      — HM module: programs.neovim + xdg.configFile + home.packages
plugins.nix     — pkgs -> [ 11 vimPlugins, nvim-treesitter with 17 parsers ]
tools.nix       — pkgs -> [ 8 editor-coupled tools ]
lua/            — 9 Lua files (config.lua + 8 required modules)
```

## Deferred

If a genuinely Nix-less host ever matters, revisit `vim.pack` (built
into nvim 0.12+) as a fallback plugin manager. Today the nixpkgs-
everywhere premise makes that work unnecessary.
