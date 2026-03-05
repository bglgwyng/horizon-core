# Nix modules loaded by import-tree for flake-parts
local: {

  imports = [
    local.inputs.haskell-make-package-set.flakeModule
    local.inputs.horizon-supported-systems.flakeModule
  ];

  systems = local.config.horizon.systems.supported;

  perSystem = { pkgs, lib, system, ... }: {

    haskell.packageSet =

      let
        modifiers = import ../modifiers.nix { inherit pkgs; };
        haskellLib = pkgs.haskell.lib;
      in
      {
        buildHaskellPackages = local.inputs.horizon-build-packages.legacyPackages.${system};
        enable = true;
        ghc = local.inputs.horizon-build-packages.packages.${system}.ghc;
        initialPackages = { pkgs, ... }: import ../initial-packages.nix { inherit pkgs haskellLib; f = modifiers; };
        compilerConfig = import ../configuration/ghc.nix;
        configurationCommon = { pkgs, haskellLib }: lib.composeManyExtensions [
          (import ../configuration/patches.nix { inherit haskellLib; })
          (import ../configuration/common.nix { inherit pkgs haskellLib; })
        ];
        configurationDarwin = import ../configuration/darwin.nix;
      };

  };
}
