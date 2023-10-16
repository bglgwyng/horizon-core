{ pkgs, haskellLib }:

with pkgs.haskell.lib.compose;

final: prev: {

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

  splitmix = prev.callPackage ../pkgs/splitmix.nix { inherit (pkgs) testu01; };

  zlib = prev.callPackage ../pkgs/zlib.nix { inherit (pkgs) zlib; };

}
