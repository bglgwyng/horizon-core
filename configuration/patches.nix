{ haskellLib, ... }:

with haskellLib;

final: prev: {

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

  hint = overrideCabal
    (_:
      {
        patches = [
          ./patches/hint/01.patch
        ];
      })
    prev.hint;

  horizon-gen-nix = overrideCabal
    (_:
      {
        patches = [
          ./patches/horizon-gen-nix/01.patch
        ];
      })
    prev.horizon-gen-nix;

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

  pgp-wordlist = overrideCabal
    (_:
      {
        patches = [
          ./patches/pgp-wordlist/01.patch
        ];
      })
    prev.pgp-wordlist;

  serialise = overrideCabal
    (_:
      {
        patches = [
          ./patches/serialise/01.patch
        ];
      })
    prev.serialise;

  time = overrideCabal
    (_:
      {
        patches = [
        ];
      })
    prev.time;

  turtle = overrideCabal
    (_:
      {
        patches = [
          ./patches/turtle/01.patch
        ];
      })
    prev.turtle;

}
