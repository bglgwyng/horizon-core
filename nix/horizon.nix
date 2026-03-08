{ inputs, ... }: {
  perSystem = { pkgs, system, ... }: {
    haskell.packageSet =
      let
        modifiers = import ../modifiers.nix { inherit pkgs; };
        haskellLib = pkgs.haskell.lib;
      in
      {
        buildHaskellPackages = inputs.horizon-build-packages.legacyPackages.${system};
        enable = true;
        inherit (inputs.horizon-build-packages.packages.${system}) ghc;
        initialPackages = { pkgs, ... }: import ../initial-packages.nix { inherit pkgs haskellLib; f = modifiers; };
        compilerConfig = import ../configuration/ghc.nix;
        configurationCommon = import ../configuration/common.nix;
        configurationDarwin = import ../configuration/darwin.nix;
      };
  };
}
