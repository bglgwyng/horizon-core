{ pkgs, haskellLib }:

with pkgs.haskell.lib.compose;

_final: prev: {

  Cabal-QuickCheck = null;

  Cabal-described = null;

  Cabal-tree-diff = null;

  Cabal-tests = null;

  doctest-parallel = null;

  quickcheck-instances = null;

  pgp-wordlist = overrideCabal
    (_:
      {
        patches = [
          ./patches/pgp-wordlist-01.patch
        ];
      })
    prev.pgp-wordlist;

  splitmix = prev.callPackage ../pkgs/splitmix.nix { inherit (pkgs) testu01; };

  test-framework-th = null;

  zlib = prev.callPackage ../pkgs/zlib.nix { inherit (pkgs) zlib; };

}
