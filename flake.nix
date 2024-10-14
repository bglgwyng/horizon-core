{

  description = "A Haskell package set for the Horizon Haskell toolchain.";

  nixConfig = {
    extra-substituters = "https://horizon.cachix.org";
    extra-trusted-public-keys = "horizon.cachix.org-1:MeEEDRhRZTgv/FFGCv3479/dmJDfJ82G6kfUDxMSAw0=";
  };

  inputs = {
    flake-parts.url = "github:hercules-ci/flake-parts";
    nixpkgs.url = "github:nixos/nixpkgs/haskell-updates";
    horizon-build-packages.url = "git+https://gitlab.horizon-haskell.net/package-sets/horizon-build-packages?ref=lts/ghc-9.6.x";
  };

  outputs = inputs:
    inputs.flake-parts.lib.mkFlake { inherit inputs; }
      {
        systems = [
          "aarch64-darwin"
          "aarch64-linux"
          "x86_64-darwin"
          "x86_64-linux"
        ];
        perSystem = { pkgs, system, ... }:
          let
            buildHaskellPackages = inputs.horizon-build-packages.legacyPackages.${system};
            ghc = inputs.horizon-build-packages.packages.${system}.ghc;
            haskellLib = pkgs.haskell.lib.compose;
            modifiers = import ./modifiers.nix { inherit pkgs; };
          in
          with haskellLib;
          with pkgs.lib;
          let

            legacyPackages = pkgs.callPackage (inputs.nixpkgs + /pkgs/development/haskell-modules) {
              inherit buildHaskellPackages;
              compilerConfig = pkgs.callPackage ./configuration/ghc.nix { inherit haskellLib; };
              configurationArm = { pkgs, haskellLib }: self: super: { };
              configurationCommon = import ./configuration/common.nix;
              configurationDarwin = import ./configuration/darwin.nix;
              configurationNix = { pkgs, haskellLib }: self: super: { };
              inherit haskellLib;
              inherit ghc;
              initialPackages = { pkgs, ... }: import ./initial-packages.nix { inherit pkgs haskellLib; f = modifiers; };
              nonHackagePackages = { pkgs, haskellLib }: self: super: { };
            };

            packages = filterAttrs (_: isDerivation) legacyPackages;

          in
          {

            _module.args.pkgs = import inputs.nixpkgs {
              inherit system;
              config.allowUnfree = true;
            };

            inherit legacyPackages;

            inherit packages;

          };
      };
}
