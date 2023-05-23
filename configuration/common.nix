{ pkgs, haskellLib }:

with pkgs.haskell.lib;

final: prev: {

  hopenssl = prev.hopenssl.override { openssl = pkgs.openssl; };

  splitmix = prev.callPackage ../pkgs/splitmix.nix { inherit (pkgs) testu01; };

  zlib = prev.callPackage ../pkgs/zlib.nix { inherit (pkgs) zlib; };

}
