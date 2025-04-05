{ haskellLib, ... }:

with haskellLib;

final: prev: {

  QuickCheck = overrideCabal
    (_:
      {
        patches = [
          ./patches/QuickCheck/01.patch
        ];
      })
    prev.QuickCheck;

  cabal2nix = overrideCabal
    (_:
      {
        patches = [
          ./patches/cabal2nix/01.patch
        ];
      })
    prev.cabal2nix;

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

  fsnotify = overrideCabal
    (_:
      {
        patches = [
          ./patches/fsnotify/01.patch
        ];
      })
    prev.fsnotify;

  hpack = overrideCabal
    (_:
      {
        patches = [
          ./patches/hpack/01.patch
        ];
      })
    prev.hpack;

  integer-logarithms = overrideCabal
    (_:
      {
        patches = [
          ./patches/integer-logarithms/01.patch
        ];
      })
    prev.integer-logarithms;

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