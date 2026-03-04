{ inputs, ... }:

{
  imports = [
    inputs.haskell-make-package-set.flakeModule
  ];

  perSystem = { pkgs, system, configurationCommon, configurationDarwin, ... }:
    let
      modifiers = import ../modifiers.nix { inherit pkgs; };
      haskellLib = pkgs.haskell.lib;
    in
    {
      haskell.packageSet = {
        buildHaskellPackages = inputs.horizon-build-packages.legacyPackages.${system};
        enable = true;
        ghc = inputs.horizon-build-packages.packages.${system}.ghc;
        initialPackages = { pkgs, ... }: import ../initial-packages.nix { inherit pkgs haskellLib; f = modifiers; };
        # Get compilerConfig from horizon-ghc through horizon-build-packages
        inherit (inputs.horizon-ghc.lib) compilerConfig;
        inherit configurationCommon configurationDarwin;
      };
    };
}
