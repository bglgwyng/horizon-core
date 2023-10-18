{

  description = "A Haskell package set for the Horizon Haskell toolchain.";

  nixConfig = {
    extra-substituters = "https://horizon.cachix.org";
    extra-trusted-public-keys = "horizon.cachix.org-1:MeEEDRhRZTgv/FFGCv3479/dmJDfJ82G6kfUDxMSAw0=";
  };

  inputs = {
    flake-parts.url = "github:hercules-ci/flake-parts";
    lint-utils.url = "git+https://gitlab.nixica.dev/nix/lint-utils";
    nixpkgs.url = "github:nixos/nixpkgs/haskell-updates";
  };

  outputs =
    inputs@
    { self
    , flake-parts
    , lint-utils
    , nixpkgs
    , ...
    }:
    flake-parts.lib.mkFlake { inherit inputs; }
      {
        systems = [
          "aarch64-darwin"
          "x86_64-darwin"
          "x86_64-linux"
        ];
        perSystem = { system, ... }:
          let
            pkgs = import nixpkgs { inherit system; config.allowUnfree = true; };
            haskellLib = pkgs.haskell.lib.compose;
          in
          with haskellLib;
          with pkgs.lib;
          let

            ghcData = builtins.fromJSON (builtins.readFile "${self}/ghc.json");

            buildLegacyPackages = (pkgs.callPackage (nixpkgs + /pkgs/development/haskell-modules) {
              buildHaskellPackages = pkgs.haskell.packages.ghc947;
              compilerConfig = pkgs.callPackage ./configuration/ghc.nix { inherit haskellLib; };
              configurationArm = { pkgs, haskellLib }: self: super: { };
              configurationCommon = import ./configuration/common.nix;
              configurationDarwin = { pkgs, haskellLib }: self: super: { };
              configurationNix = { pkgs, haskellLib }: self: super: { };
              ghc = pkgs.haskell.compiler.ghc947;
              inherit haskellLib;
              initialPackages = import ./initial-packages.nix;
              nonHackagePackages = self: super: { };
            }).extend (import ./configuration/hacking.nix);

            legacyPackages = (pkgs.callPackage (nixpkgs + /pkgs/development/haskell-modules) {
              buildHaskellPackages = buildLegacyPackages;
              compilerConfig = pkgs.callPackage ./configuration/ghc.nix { inherit haskellLib; };
              configurationArm = { pkgs, haskellLib }: self: super: { };
              configurationCommon = import ./configuration/common.nix;
              configurationDarwin = { pkgs, haskellLib }: self: super: { };
              configurationNix = { pkgs, haskellLib }: self: super: { };
              ghc = pkgs.haskell.compiler.ghc947;
              inherit haskellLib;
              initialPackages = import ./initial-packages.nix;
              nonHackagePackages = self: super: { };
            }).extend (import ./configuration/hacking.nix);

            packages = filterAttrs (_: isDerivation) legacyPackages;

          in
          {

            checks = with lint-utils.linters.${system}; {
              dhall-format = dhall-format { src = self; };
              nixpkgs-fmt = nixpkgs-fmt { src = self; find = "flake.nix"; };
              stylish-haskell = stylish-haskell { src = self; };
            };

            inherit legacyPackages;

            inherit packages;

          };
      };
}
