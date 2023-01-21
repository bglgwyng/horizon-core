{ pkgs, haskellLib }:

with pkgs.haskell.lib;

final: prev: {

  hopenssl = prev.hopenssl.override { openssl = pkgs.openssl_1_1; };

  zlib = prev.callPackage ./pkgs/zlib.nix { inherit (pkgs) zlib; };

}
