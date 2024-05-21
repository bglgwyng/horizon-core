{

  description = "A Haskell package set for the Horizon Haskell toolchain.";

  nixConfig = {
    extra-substituters = "https://horizon.cachix.org";
    extra-trusted-public-keys = "horizon.cachix.org-1:MeEEDRhRZTgv/FFGCv3479/dmJDfJ82G6kfUDxMSAw0=";
  };

  inputs = {
    flake-parts.follows = "horizon-build-packages/flake-parts";
    horizon-build-packages.url = "git+https://gitlab.horizon-haskell.net/package-sets/horizon-build-packages";
    horizon-hoogle.url = "git+https://gitlab.horizon-haskell.net/nix/horizon-hoogle";
    nixpkgs.follows = "horizon-build-packages/nixpkgs";
  };

  outputs =
    inputs@
    { self
    , flake-parts
    , horizon-build-packages
    , nixpkgs
    , ...
    }:
    flake-parts.lib.mkFlake { inherit inputs; }
      {
        systems = [
          "aarch64-darwin"
          "aarch64-linux"
          "x86_64-darwin"
          "x86_64-linux"
        ];
        imports = [
#          inputs.horizon-hoogle.flakeModule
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
              configurationCommon = { pkgs, haskellLib }: composeManyExtensions [
                (import ./configuration/patches.nix { inherit haskellLib; })
                (import ./configuration/common.nix { inherit pkgs haskellLib; })
              ];
              configurationDarwin = import ./configuration/darwin.nix;
              configurationNix = { pkgs, haskellLib }: self: super: { };
              inherit ghc;
              inherit haskellLib;
              initialPackages = import ./initial-packages.nix;
              nonHackagePackages = { pkgs, haskellLib }: self: super: { };
            };

            packages = filterAttrs (_: isDerivation) legacyPackages;

          in
          {

            _module.args.pkgs = import nixpkgs {
              inherit system;
              config.allowUnfree = true;
            };

            inherit legacyPackages;

            inherit packages;

          };
      };
}
