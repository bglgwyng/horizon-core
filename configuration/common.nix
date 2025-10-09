{ pkgs, haskellLib }:

with pkgs.haskell.lib.compose;

final: prev: {

  Cabal-QuickCheck = null;

  Cabal-described = null;

  Cabal-tree-diff = null;

  Cabal-tests = null;

  bytestring-handle = null;

  fingertree-psqueue = overrideCabal
    (_:
      {
        patches = [
          ./patches/fingertree-psqueue-01.patch
        ];
      })
    prev.fingertree-psqueue;

  gitlab-haskell = null;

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
