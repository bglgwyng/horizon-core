{ haskellLib, ... }:

with haskellLib;

final: prev: {

  pgp-wordlist = overrideCabal
    (_:
      {
        patches = [
          ./patches/pgp-wordlist-01.patch
        ];
      })
    prev.pgp-wordlist;

}