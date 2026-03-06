{ haskellLib, ... }:

with haskellLib;

final: prev: {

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

  # serialise already uses jailbreak = true, so no patch needed
  serialise = prev.serialise;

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