{ inputs, ... }: {
  imports = [ inputs.horizon-flake-parts.modules.flake.horizon-ci ];
  horizon.ci.enable = true;
  horizon.ci.horizon-gen-nix.enable = true;
}
