{

  description = "A Haskell package set for the Horizon Haskell toolchain.";

  nixConfig = {
    extra-substituters = "https://horizon.cachix.org";
    extra-trusted-public-keys = "horizon.cachix.org-1:MeEEDRhRZTgv/FFGCv3479/dmJDfJ82G6kfUDxMSAw0=";
  };

  inputs = {
    import-tree.url = "github:vic/import-tree";
    flake-parts.url = "github:hercules-ci/flake-parts";
    gitlab-omnix-ci.url = "git+https://gitlab.horizon-haskell.net/nix/gitlab-omnix-ci";
    horizon-build-packages.url = "git+https://gitlab.horizon-haskell.net/package-sets/horizon-build-packages?ref=lts/ghc-9.14.x";
    horizon-supported-systems.url = "git+https://gitlab.horizon-haskell.net/nix/horizon-supported-systems?ref=refs/tags/1.1.0";
    haskell-make-package-set.url = "git+https://gitlab.horizon-haskell.net/nix/haskell-make-package-set?ref=refs/tags/0.1.0";
    nixpkgs.follows = "horizon-build-packages/nixpkgs";
  };

  outputs = inputs: inputs.flake-parts.lib.mkFlake { inherit inputs; } (inputs.import-tree ./nix);
    inputs.flake-parts.lib.mkFlake { inherit inputs; }
      ({config, ...}: {

        imports = [
          inputs.gitlab-omnix-ci.flakeModule
          inputs.haskell-make-package-set.flakeModule
          inputs.horizon-supported-systems.flakeModule
        ];

        systems = config.horizon.systems.supported;

        perSystem = { pkgs, lib, system, ... }: {

          gitlab.ci.omnix = {
            enable = system == config.horizon.systems.ci.host;
            cachix = "horizon";
            systems = config.horizon.systems.ci.targets;
          };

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
      });
}
