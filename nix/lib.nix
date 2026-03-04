{ config, ... }: {

  # Export configuration functions for haskell-make-package-set
  flake.lib.configurationCommon = import ../config/configuration-common.nix;
  flake.lib.configurationDarwin = import ../config/configuration-darwin.nix;

  perSystem = { pkgs, ... }: {
    # Make config functions available to haskell.packageSet
    _module.args.configurationCommon = config.flake.lib.configurationCommon { inherit pkgs; haskellLib = pkgs.haskell.lib; };
    _module.args.configurationDarwin = config.flake.lib.configurationDarwin { inherit pkgs; haskellLib = pkgs.haskell.lib; };
  };

}
