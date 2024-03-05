{ haskellLib, ... }:

with haskellLib;

final: prev: {

  doctest-parallel = overrideCabal
    (_:
      {
        patches = [
          ./patches/doctest-parallel/01.patch
        ];
      })
    prev.doctest-parallel;

  fingertree-psqueue = overrideCabal
    (_:
      {
        patches = [
          ./patches/fingertree-psqueue/01.patch
        ];
      })
    prev.fingertree-psqueue;

  hashable = overrideCabal
    (_:
      {
        patches = [
          ./patches/hashable/01.patch
        ];
      })
    prev.hashable;

  hpack = overrideCabal
    (_:
      {
        patches = [
          ./patches/hpack/01.patch
        ];
      })
    prev.hpack;

  language-haskell-extract = overrideCabal
    (_:
      {
        patches = [
          ./patches/language-haskell-extract/01.patch
        ];
      })
    prev.language-haskell-extract;

  lens-family-th = overrideCabal
    (_:
      {
        patches = [
          ./patches/lens-family-th/01.patch
        ];
      })
    prev.lens-family-th;

  parsec-class = overrideCabal
    (_:
      {
        patches = [
        ];
      })
    prev.parsec-class;

  pgp-wordlist = overrideCabal
    (_:
      {
        patches = [
          ./patches/pgp-wordlist/01.patch
        ];
      })
    prev.pgp-wordlist;

  rebase = overrideCabal
    (_:
      {
        patches = [
          ./patches/rebase/01.patch
        ];
      })
    prev.rebase;

  semirings = overrideCabal
    (_:
      {
        patches = [
          ./patches/semirings/01.patch
        ];
      })
    prev.semirings;

  th-compat = overrideCabal
    (_:
      {
        patches = [
          ./patches/th-compat/01.patch
        ];
      })
    prev.th-compat;

}