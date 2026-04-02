local: {
  perSystem =
    { pkgs, system, ... }:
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
          description = "Core Haskell package set for the Horizon toolchain (lts/ghc-9.6.x)";

          base = {
            buildHaskellPackages = local.inputs.horizon-build-packages.legacyPackages.${system};
            inherit (local.inputs.horizon-build-packages.packages.${system}) ghc;
            initialPackages = { pkgs, ... }: import ../initial-packages.nix { inherit pkgs haskellLib; f = modifiers; };
            compilerConfig = import ../configuration/ghc.nix;
            configurationCommon = import ../configuration/common.nix;
            configurationDarwin = import ../configuration/darwin.nix;
          };
        };
    };
}
