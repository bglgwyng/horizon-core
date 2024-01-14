{

  description = "A Haskell package set for the Horizon Haskell toolchain.";

  nixConfig = {
    extra-substituters = "https://horizon.cachix.org";
    extra-trusted-public-keys = "horizon.cachix.org-1:MeEEDRhRZTgv/FFGCv3479/dmJDfJ82G6kfUDxMSAw0=";
  };

  inputs = {
    flake-parts.url = "github:hercules-ci/flake-parts";
    horizon-build-packages.url = "git+https://gitlab.horizon-haskell.net/package-sets/horizon-build-packages?ref=lts/ghc-9.8.x";
    horizon-hoogle.url = "git+https://gitlab.horizon-haskell.net/nix/horizon-hoogle";
    lint-utils.url = "git+https://gitlab.nixica.dev/nix/lint-utils";
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs =
    inputs@
    { self
    , flake-parts
    , horizon-build-packages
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
        imports = [
          inputs.horizon-hoogle.flakeModule
        ];
        perSystem = { pkgs, system, ... }:
          let
            haskellLib = pkgs.haskell.lib.compose;
          in
          with haskellLib;
          with pkgs.lib;
          let

            ghc = horizon-build-packages.packages.${system}.ghc;

            legacyPackages = pkgs.callPackage (nixpkgs + /pkgs/development/haskell-modules) {
              buildHaskellPackages = horizon-build-packages.legacyPackages.${system};
              compilerConfig = pkgs.callPackage ./configuration/ghc.nix { inherit haskellLib; };
              configurationArm = { pkgs, haskellLib }: self: super: { };
              configurationCommon = import ./configuration/common.nix;
              configurationDarwin = { pkgs, haskellLib }: self: super: { };
              configurationNix = { pkgs, haskellLib }: self: super: { };
              inherit ghc;
              inherit haskellLib;
              initialPackages = import ./initial-packages.nix;
              nonHackagePackages = self: super: { };
            };

            packages = filterAttrs (_: isDerivation) legacyPackages;

          in
          {

            _module.args.pkgs = import nixpkgs {
              inherit system;
              config.allowUnfree = true;
            };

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
