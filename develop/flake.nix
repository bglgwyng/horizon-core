{

  nixConfig = {
    extra-substituters = "https://horizon.cachix.org";
    extra-trusted-public-keys = "horizon.cachix.org-1:MeEEDRhRZTgv/FFGCv3479/dmJDfJ82G6kfUDxMSAw0=";
  };

  inputs = {
    flake-parts.url = "github:hercules-ci/flake-parts";
    horizon-gen-nix.url = "git+https://gitlab.horizon-haskell.net/haskell/horizon-gen-nix?ref=refs/tags/0.10.3";
    horizon-shell.url = "git+https://gitlab.horizon-haskell.net/shells/horizon-shell?ref=refs/tags/0.0.8";
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable";
  };

  outputs =
    inputs@
    { self
    , flake-parts
    , nixpkgs
    , ...
    }:
    flake-parts.lib.mkFlake { inherit inputs; }
      {
        systems = [
          "x86_64-linux"
        ];
        perSystem = { config, system, final, inputs', ... }:
          let
            pkgs = import inputs.nixpkgs { inherit system; };
          in
          {

            apps = {
              horizon-gen-nix = inputs.horizon-gen-nix.apps.${system}.default;
            };

            devShells.default = pkgs.mkShell {
              buildInputs = [
                inputs.horizon-shell.packages.${system}.default
              ];
              shellHook = ''
                exec horizon-shell
              '';
            };

          };
      };
}
