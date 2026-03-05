{

  description = "A Haskell package set for the Horizon Haskell toolchain.";

  nixConfig = {
    extra-substituters = "https://horizon.cachix.org";
    extra-trusted-public-keys = "horizon.cachix.org-1:MeEEDRhRZTgv/FFGCv3479/dmJDfJ82G6kfUDxMSAw0=";
  };

  inputs = {
    import-tree.url = "github:vic/import-tree";
    flake-parts.url = "github:hercules-ci/flake-parts";
    gitlab-ci.url = "git+https://gitlab.horizon-haskell.net/nix/gitlab-ci?ref=refs/tags/0.8.0";
    horizon-build-packages.url = "git+https://gitlab.horizon-haskell.net/package-sets/horizon-build-packages?ref=lts/ghc-9.12.x";
    horizon-supported-systems.url = "git+https://gitlab.horizon-haskell.net/nix/horizon-supported-systems?ref=refs/tags/1.1.0";
    haskell-make-package-set.url = "git+https://gitlab.horizon-haskell.net/nix/haskell-make-package-set?ref=refs/tags/0.1.0";
    nixpkgs.follows = "horizon-build-packages/nixpkgs";
  };

  outputs = inputs: inputs.flake-parts.lib.mkFlake { inherit inputs; } (inputs.import-tree ./nix);
}
