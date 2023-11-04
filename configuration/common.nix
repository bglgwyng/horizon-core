{ pkgs, haskellLib }:

with pkgs.haskell.lib.compose;

final: prev: {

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

  language-haskell-extract = overrideCabal
    (_:
      {
        patches = [
          ./patches/language-haskell-extract-01.patch
        ];
      })
    prev.language-haskell-extract;

  nothunks = overrideCabal
    (_:
      {
        patches = [
          ./patches/nothunks-01.patch
        ];
      })
    prev.nothunks;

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
