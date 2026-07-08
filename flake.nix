{
  description = "Standalone nvim flake — Lua tree, nixpkgs-pinned plugins, HM module";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";

  outputs = { self, nixpkgs }:
    let
      systems = [ "x86_64-linux" "aarch64-linux" ];
      forEachSystem = nixpkgs.lib.genAttrs systems;
      nixpkgsFor = forEachSystem (system:
        import nixpkgs { inherit system; overlays = [ ]; }
      );
    in
    {
      # `nix run github:.../nvim` → wrapped nvim with plugins + Lua tree
      # + tools on PATH. Works with no host config; ~150MB closure.
      packages = forEachSystem (system: {
        default = nixpkgsFor.${system}.callPackage ./package.nix {
          plugins = import ./plugins.nix { pkgs = nixpkgsFor.${system}; };
          tools = import ./tools.nix { pkgs = nixpkgsFor.${system}; };
        };
      });

      # Home Manager module: see ./module.nix
      homeModules.default = import ./module.nix;

      # HM nixpkgs-compatible output (so HM can include this flake)
      legacyPackages = forEachSystem (system: nixpkgsFor.${system});
    };
}
