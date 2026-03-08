{ inputs, ... }: {
  imports = [
    inputs.horizon-flake-parts.flakeModule
  ];

  horizon.systems.supported.enable = true;
  horizon.ci.enable = true;
  horizon.ci.horizon-gen-nix = true;
  horizon.formatting.enable = true;
  horizon.formatting.excludes = [
    "initial-packages.nix"
    "pkgs/*"
    "horizon.lock"
    "configuration/*"
    "modifiers.nix"
  ];
}
