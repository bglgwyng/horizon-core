{ pkgs, haskellLib }:

with pkgs.haskell.lib.compose;

final: prev: {

  Cabal-QuickCheck = null;

  Cabal-described = null;

  Cabal-tree-diff = null;

  bytestring-handle = null; # fixable

  fingertree-psqueue = overrideCabal
    (_:
      {
        patches = [
          ./patches/fingertree-psqueue-01.patch
        ];
      })
    prev.fingertree-psqueue;

  gitlab-haskell = null; # switch connection for crypton-connection

  haskell-src-meta = overrideCabal
    (_:
      {
        patches = [
          ./patches/haskell-src-meta-01.patch
        ];
      })
    prev.haskell-src-meta;

  hnix = overrideCabal
    (_:
      {
        patches = [
          ./patches/hnix-01.patch
        ];
      })
    prev.hnix;

  language-haskell-extract = overrideCabal
    (_:
      {
        patches = [
          ./patches/language-haskell-extract-01.patch
        ];
      })
    prev.language-haskell-extract;

  lens-family-th = overrideCabal
    (_:
      {
        patches = [
          ./patches/lens-family-th-01.patch
        ];
      })
    prev.lens-family-th;

  nothunks = overrideCabal
    (_:
      {
        patches = [
          ./patches/nothunks-01.patch
        ];
      })
    prev.nothunks;

  parsec-class = overrideCabal
    (_:
      {
        patches = [
          ./patches/parsec-class-01.patch
        ];
      })
    prev.parsec-class;

  pgp-wordlist = overrideCabal
    (_:
      {
        patches = [
          ./patches/pgp-wordlist-01.patch
        ];
      })
    prev.pgp-wordlist;

  splitmix = prev.callPackage ../pkgs/splitmix.nix { inherit (pkgs) testu01; };

  zlib = prev.callPackage ../pkgs/zlib.nix { inherit (pkgs) zlib; };

}
