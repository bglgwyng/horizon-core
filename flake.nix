{

  description = "A Haskell package set for the Horizon Haskell toolchain.";

  nixConfig = {
    extra-substituters = "https://horizon.cachix.org";
    extra-trusted-public-keys = "horizon.cachix.org-1:MeEEDRhRZTgv/FFGCv3479/dmJDfJ82G6kfUDxMSAw0=";
  };

  inputs = {
    horizon-build-packages.url = "git+https://gitlab.horizon-haskell.net/package-sets/horizon-build-packages?ref=refs/heads/lts/ghc-9.14.x";
    horizon-flake-parts.url = "git+https://gitlab.horizon-haskell.net/nix/horizon-flake-parts?ref=refs/tags/0.18.0";
    nixica.follows = "horizon-flake-parts/nixica";
    nixpkgs.follows = "horizon-build-packages/nixpkgs";
  };

  outputs = inputs: inputs.nixica.lib.mkFlake { inherit inputs; modules = ./nix; ci.modules = ./ci/nix; };
}
