{
  description = "A Haskell package set for the Horizon Haskell toolchain.";

  nixConfig = {
    extra-substituters = "https://horizon.cachix.org";
    extra-trusted-public-keys = "horizon.cachix.org-1:MeEEDRhRZTgv/FFGCv3479/dmJDfJ82G6kfUDxMSAw0=";
  };

  inputs = {
    flake-parts.url = "github:hercules-ci/flake-parts";
    gitlab-ci-omnix.url = "git+https://gitlab.horizon-haskell.net/nix/gitlab-omnix-ci?ref=refs/tags/0.5.0";
    haskell-make-package-set.url = "git+https://gitlab.horizon-haskell.net/nix/haskell-make-package-set?ref=refs/tags/0.1.0";
    horizon-build-packages.url = "git+https://gitlab.horizon-haskell.net/package-sets/horizon-build-packages?ref=lts/ghc-9.10.x";
    horizon-ghc.follows = "horizon-build-packages/horizon-ghc";
    horizon-supported-systems.url = "git+https://gitlab.horizon-haskell.net/nix/horizon-supported-systems?ref=refs/tags/1.1.0";
    import-tree.url = "github:vic/import-tree";
    treefmt-nix.url = "github:numtide/treefmt-nix";
    nixpkgs.follows = "horizon-build-packages/nixpkgs";
  };

  outputs = inputs: inputs.flake-parts.lib.mkFlake { inherit inputs; } (inputs.import-tree ./nix);
}
