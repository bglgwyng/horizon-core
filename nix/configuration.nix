local: {

  # Export all configuration functions as library functions
  flake.lib = {

    # Configuration for common package overrides
    configurationCommon = { pkgs, haskellLib }:

      with pkgs.haskell.lib.compose;

      final: prev: {

        serialise = prev.serialise.overrideAttrs (old: old // { patchFlags = [ "--binary" ]; });

        turtle = prev.turtle.overrideAttrs (old: old // { patchFlags = [ "--binary" ]; });

        Cabal-QuickCheck = null;

        Cabal-described = null;

        Cabal-tree-diff = null;

        Cabal-tests = null;

        doctest-parallel = null;

        splitmix = prev.callPackage ../pkgs/splitmix.nix { inherit (pkgs) testu01; };

        quickcheck-instances = null;

        test-framework-th = null;

        zlib = prev.callPackage ../pkgs/zlib.nix { inherit (pkgs) zlib; };

      };

    # Configuration for package patches
    configurationPatches = { haskellLib, ... }:

      with haskellLib;

      final: prev: {

        horizon-gen-nix = overrideCabal
          (_: {
            patches = [
              ../config/patches/horizon-gen-nix/01.patch
            ];
          })
          prev.horizon-gen-nix;

        hpack = overrideCabal
          (_: {
            patches = [
              ../config/patches/hpack/01.patch
            ];
          })
          prev.hpack;

        integer-logarithms = overrideCabal
          (_: {
            patches = [
              ../config/patches/integer-logarithms/01.patch
            ];
          })
          prev.integer-logarithms;

        pgp-wordlist = overrideCabal
          (_: {
            patches = [
              ../config/patches/pgp-wordlist/01.patch
            ];
          })
          prev.pgp-wordlist;

        serialise = overrideCabal
          (_: {
            patches = [
              ../config/patches/serialise/01.patch
            ];
          })
          prev.serialise;

        time = overrideCabal
          (_: {
            patches = [ ];
          })
          prev.time;

        turtle = overrideCabal
          (_: {
            patches = [
              ../config/patches/turtle/01.patch
            ];
          })
          prev.turtle;

      };

    # Configuration for Darwin-specific overrides
    configurationDarwin = { pkgs, haskellLib }:

      final: prev: {

        rdtsc = null;

        procex = null;

      };

  };

}
