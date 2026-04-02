_local: {
  horizon.systems.supported.enable = true;
  horizon.formatting.enable = true;
  horizon.formatting.excludes = [
    "initial-packages.nix"
    "pkgs/*"
    "horizon.lock"
    "configuration/*"
    "modifiers.nix"
  ];
}
