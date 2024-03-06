{ pkgs, haskellLib }:

with pkgs.haskell.lib.compose;

final: prev: {

  Cabal-QuickCheck = null;

  Cabal-tests = null;

  Cabal-described = null;

  Cabal-tree-diff = null;

  bytestring-handle = null; # fixable

  gitlab-haskell = null; # switch connection for crypton-connection

  hfsevents = null;

  interpolate = null; #th

  semirings = prev.semirings.overrideAttrs (old : old // { patchFlags = ["--binary"]; });

  splitmix = prev.callPackage ../pkgs/splitmix.nix { inherit (pkgs) testu01; };

  test-framework-th = null; #th

  zlib = prev.callPackage ../pkgs/zlib.nix { inherit (pkgs) zlib; };

}
