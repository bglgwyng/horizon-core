{

  description = "A Haskell package set for the Horizon Haskell toolchain.";

  nixConfig = {
    extra-substituters = "https://horizon.cachix.org";
    extra-trusted-public-keys = "horizon.cachix.org-1:MeEEDRhRZTgv/FFGCv3479/dmJDfJ82G6kfUDxMSAw0=";
  };

  inputs = {
    flake-parts.url = "github:hercules-ci/flake-parts";
    import-tree.url = "github:vic/import-tree";
    horizon-flake-parts.url = "git+https://gitlab.horizon-haskell.net/nix/horizon-flake-parts?ref=refs/tags/0.12.1";
    horizon-build-packages.url = "git+https://gitlab.horizon-haskell.net/package-sets/horizon-build-packages?ref=lts/ghc-9.10.x";
    nixpkgs.follows = "horizon-build-packages/nixpkgs";
  };

  outputs = inputs: inputs.flake-parts.lib.mkFlake { inherit inputs; } (inputs.import-tree ./nix);
}
