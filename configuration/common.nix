{ pkgs, haskellLib }:

final: prev: {

  Cabal-QuickCheck = null;

  Cabal-tests = null;

  Cabal-described = null;

  Cabal-tree-diff = null;

  crypto-api-tests = null;

  doctest-parallel = null;

  hfsevents = null;

  pgp-wordlist = null;

  splitmix = prev.callPackage ../pkgs/splitmix.nix { inherit (pkgs) testu01; };

  test-framework = null;

  test-framework-hunit = null;

  test-framework-quickcheck2 = null;

  test-framework-th = null;

  zlib = prev.callPackage ../pkgs/zlib.nix { inherit (pkgs) zlib; };

}
