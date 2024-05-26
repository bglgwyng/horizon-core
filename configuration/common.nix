{ pkgs, haskellLib }:

final: prev: {

  Cabal-QuickCheck = null;

  Cabal-tests = null;

  Cabal-described = null;

  Cabal-tree-diff = null;

  hfsevents = null;

  splitmix = prev.callPackage ../pkgs/splitmix.nix { inherit (pkgs) testu01; };

  zlib = prev.callPackage ../pkgs/zlib.nix { inherit (pkgs) zlib; };

}
