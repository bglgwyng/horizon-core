{ pkgs, haskellLib }:

with pkgs.haskell.lib.compose;

_final: prev: {

  serialise = prev.serialise.overrideAttrs (old: old // { patchFlags = [ "--binary" ]; });

  turtle = prev.turtle.overrideAttrs (old: old // { patchFlags = [ "--binary" ]; });

  Cabal-QuickCheck = null;

  Cabal-described = null;

  Cabal-tree-diff = null;

  Cabal-tests = null;

  doctest-parallel = null;

  splitmix = prev.callPackage ../pkgs/splitmix.nix { inherit (pkgs) testu01; };

  quickcheck-instances = null;

  test-framework-th = null;

  zlib = prev.callPackage ../pkgs/zlib.nix { inherit (pkgs) zlib; };

}
