{ pkgs, haskellLib }:

with pkgs.haskell.lib.compose;

final: prev: {

  Cabal-QuickCheck = null;

  Cabal-tests = null;

  Cabal-described = null;

  Cabal-tree-diff = null;

  bytestring-handle = null; # fixable

  doctest-parallel = overrideCabal
    (_:
      {
        patches = [
          ./patches/doctest-parallel-01.patch
        ];
      })
    prev.doctest-parallel;


  fingertree-psqueue = overrideCabal
    (_:
      {
        patches = [
          ./patches/fingertree-psqueue-01.patch
        ];
      })
    prev.fingertree-psqueue;

  gitlab-haskell = null; # switch connection for crypton-connection

  hpack = overrideCabal
    (_:
      {
        patches = [
          ./patches/hpack-01.patch
        ];
      })
    prev.hpack;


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

  hashable = overrideCabal
    (_:
      {
        patches = [
          ./patches/hashable-01.patch
        ];
      })
    prev.hashable;

  th-compat = overrideCabal
    (_:
      {
        patches = [
          ./patches/th-compat-01.patch
        ];
      })
    prev.th-compat;

  pgp-wordlist = overrideCabal
    (_:
      {
        patches = [
          ./patches/pgp-wordlist-01.patch
        ];
      })
    prev.pgp-wordlist;

  rebase = overrideCabal
    (_:
      {
        patches = [
          ./patches/rebase-01.patch
        ];
      })
    prev.rebase;

  semirings = overrideCabal
    (_:
      {
        patches = [
          ./patches/semirings-01.patch
        ];
      })
    (prev.semirings.overrideAttrs (old : old // { patchFlags = ["--binary"]; }));




  splitmix = prev.callPackage ../pkgs/splitmix.nix { inherit (pkgs) testu01; };

  zlib = prev.callPackage ../pkgs/zlib.nix { inherit (pkgs) zlib; };

}
