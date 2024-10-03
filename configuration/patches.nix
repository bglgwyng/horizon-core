{ haskellLib, ... }:

with haskellLib;

final: prev: {

  dhall = overrideCabal
    (_:
      {
        patches = [
          ./patches/dhall/01.patch
        ];
      })
    prev.dhall;

  extra = overrideCabal
    (_:
      {
        patches = [
          ./patches/extra/01.patch
        ];
      })
    prev.extra;

  fingertree-psqueue = overrideCabal
    (_:
      {
        patches = [
          ./patches/fingertree-psqueue/01.patch
        ];
      })
    prev.fingertree-psqueue;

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

  nothunks = overrideCabal
    (_:
      {
        patches = [
          ./patches/nothunks/01.patch
        ];
      })
    prev.nothunks;

  pgp-wordlist = overrideCabal
    (_:
      {
        patches = [
          ./patches/pgp-wordlist/01.patch
        ];
      })
    prev.pgp-wordlist;

  th-lift = overrideCabal
    (_:
      {
        patches = [
          ./patches/th-lift/01.patch
        ];
      })
    prev.th-lift;

  th-orphans = overrideCabal
    (_:
      {
        patches = [
          ./patches/th-orphans/01.patch
        ];
      })
    prev.th-orphans;

}