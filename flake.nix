{

  description = "A Haskell package set for the Horizon Haskell toolchain.";

  nixConfig = {
    extra-substituters = "https://horizon.cachix.org";
    extra-trusted-public-keys = "horizon.cachix.org-1:MeEEDRhRZTgv/FFGCv3479/dmJDfJ82G6kfUDxMSAw0=";
  };

  inputs = {

    horizon-flake-parts.url = "git+https://gitlab.horizon-haskell.net/nix/horizon-flake-parts";
    horizon-build-packages.url = "git+https://gitlab.horizon-haskell.net/package-sets/horizon-build-packages?ref=lts/ghc-9.12.x";
    horizon-hoogle.url = "git+https://gitlab.horizon-haskell.net/nix/horizon-hoogle";
    nixpkgs.url = "github:NixOS/nixpkgs/haskell-updates";
  };

  outputs =
    inputs: inputs.horizon-flake-parts.lib.mkFlake { inherit inputs; }
      {
        systems = [
          "aarch64-darwin"
          "aarch64-linux"
          "x86_64-darwin"
          "x86_64-linux"
        ];
        imports = [
          inputs.horizon-hoogle.flakeModule
        ];
        perSystem = { pkgs, system, ... }:
          let
            haskellLib = pkgs.haskell.lib.compose;
            modifiers = import ./modifiers.nix { inherit pkgs; };
          in
          with haskellLib;
          with pkgs.lib;
          let

            ghc = inputs.horizon-build-packages.packages.${system}.ghc;

            legacyPackages = pkgs.callPackage (inputs.nixpkgs + /pkgs/development/haskell-modules) {
              buildHaskellPackages = inputs.horizon-build-packages.legacyPackages.${system};
              compilerConfig = pkgs.callPackage ./configuration/ghc.nix { inherit haskellLib; };
              configurationArm = { pkgs, haskellLib }: self: super: { };
              configurationCommon = { pkgs, haskellLib }: composeManyExtensions [
                (import ./configuration/patches.nix { inherit haskellLib; })
                (import ./configuration/common.nix { inherit pkgs haskellLib; })
              ];
              configurationDarwin = import ./configuration/darwin.nix;
              configurationNix = { pkgs, haskellLib }: self: super: { };
              inherit ghc;
              inherit haskellLib;
              initialPackages = { pkgs, ... }: import ./initial-packages.nix { inherit pkgs; f = modifiers; };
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
