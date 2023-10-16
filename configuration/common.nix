{ pkgs, haskellLib }:

with pkgs.haskell.lib.compose;

final: prev: {

  hopenssl = prev.hopenssl.override { inherit (pkgs) openssl; };

  language-haskell-extract = overrideCabal
    (_:
      {
        patches = [
          ./patches/language-haskell-extract-01.patch
        ];
      })
    prev.language-haskell-extract;

  lifted-async = overrideCabal
    (_:
      {
        patches = [
          ./patches/lifted-async-01.patch
          ./patches/lifted-async-02.patch
        ];
      })
    prev.lifted-async;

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
