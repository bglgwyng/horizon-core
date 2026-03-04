{ inputs, ... }: {

  imports = [
    inputs.treefmt-nix.flakeModule
  ];

  perSystem.treefmt = {
    projectRootFile = "flake.nix";
    settings.global.excludes = [
      "initial-packages.nix"
      "pkgs/*"
    ];
    programs = {
      deadnix.enable = true;
      dhall.enable = true;
      nixpkgs-fmt.enable = true;
      statix.enable = true;
    };
  };

}
