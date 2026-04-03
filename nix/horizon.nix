local: {
  perSystem =
    { pkgs, lib, system, ... }:
    {
      horizon.packageSet =
        let
          modifiers = import ../modifiers.nix { inherit pkgs; };
          haskellLib = pkgs.haskell.lib;
        in
        {
          enable = true;
          name = "horizon-core";
          requiredPackages = [
            "cabal-install"
            "cabal2nix"
            "dhall"
            "hoogle"
            "horizon-gen-nix"
            "sydtest"
          ];
          description = "Core Haskell package set for the Horizon toolchain (lts/ghc-9.10.x)";

          base = {
            buildHaskellPackages = local.inputs.horizon-build-packages.legacyPackages.${system};
            inherit (local.inputs.horizon-build-packages.packages.${system}) ghc;
            initialPackages =
              { pkgs, ... }:
              import ../initial-packages.nix {
                inherit pkgs haskellLib;
                f = modifiers;
              };
            inherit (local.inputs.horizon-build-packages.inputs.horizon-ghc.lib) compilerConfig;
            configurationCommon =
              { pkgs, haskellLib }:
              lib.composeManyExtensions [
                (import ../configuration/patches.nix { inherit haskellLib; })
                (import ../configuration/common.nix { inherit pkgs haskellLib; })
              ];
            configurationDarwin = import ../configuration/darwin.nix;
          };
        };
    };
}
