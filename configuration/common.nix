{ pkgs, haskellLib }:

with pkgs.haskell.lib.compose;

final: prev: {

  Cabal-QuickCheck = null;

  Cabal-described = null;

  Cabal-tree-diff = null;

  Cabal-tests = null;

  doctest-parallel = null;

  hoogle = doJailbreak prev.hoogle;

  horizon-spec = doJailbreak prev.horizon-spec;

  horizon-gen-nix = doJailbreak prev.horizon-gen-nix;

  horizon-spec-lens = doJailbreak prev.horizon-spec-lens;

  horizon-spec-pretty = doJailbreak prev.horizon-spec-pretty;

  quickcheck-instances = null;

  pgp-wordlist = overrideCabal
    (_:
      {
        patches = [
          ./patches/pgp-wordlist-01.patch
        ];
      })
    prev.pgp-wordlist;

  splitmix = prev.callPackage ../pkgs/splitmix.nix { inherit (pkgs) testu01; };

  test-framework-th = null;

  zlib = prev.callPackage ../pkgs/zlib.nix { inherit (pkgs) zlib; };

}
