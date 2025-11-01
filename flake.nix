{

  description = "A Haskell package set for the Horizon Haskell toolchain.";

  nixConfig = {
    extra-substituters = "https://horizon.cachix.org";
    extra-trusted-public-keys = "horizon.cachix.org-1:MeEEDRhRZTgv/FFGCv3479/dmJDfJ82G6kfUDxMSAw0=";
  };

  inputs = {
    flake-parts.url = "github:hercules-ci/flake-parts";
    nixpkgs.follows = "horizon-build-packages/nixpkgs";
    horizon-build-packages.url = "git+https://gitlab.horizon-haskell.net/package-sets/horizon-build-packages?ref=lts/ghc-9.14.x";
    haskell-make-package-set.url = "git+https://gitlab.horizon-haskell.net/nix/haskell-make-package-set?ref=refs/tags/0.1.0";
  };

  outputs = inputs:
    inputs.flake-parts.lib.mkFlake { inherit inputs; }
      {
        imports = [
          inputs.haskell-make-package-set.flakeModule
        ];

        systems = [
          "aarch64-darwin"
          "aarch64-linux"
          "x86_64-darwin"
          "x86_64-linux"
        ];

        perSystem = { pkgs, lib, system, ... }: {
          haskell.packageSet =

            let
              modifiers = import ./modifiers.nix { inherit pkgs; };
              haskellLib = pkgs.haskell.lib;
            in
            {
              buildHaskellPackages = inputs.horizon-build-packages.legacyPackages.${system};
              enable = true;
              ghc = inputs.horizon-build-packages.packages.${system}.ghc;
              initialPackages = { pkgs, ... }: import ./initial-packages.nix { inherit pkgs haskellLib; f = modifiers; };
              compilerConfig = import ./configuration/ghc.nix;
              configurationCommon = { pkgs, haskellLib }: lib.composeManyExtensions [
                (import ./configuration/patches.nix { inherit haskellLib; })
                (import ./configuration/common.nix { inherit pkgs haskellLib; })
              ];
              configurationDarwin = import ./configuration/darwin.nix;
            };

        };
      };
}
