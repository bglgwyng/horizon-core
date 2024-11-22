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

  feedback = overrideCabal
    (_:
      {
        patches = [
          ./patches/feedback/01.patch
        ];
      })
    prev.feedback;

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

}