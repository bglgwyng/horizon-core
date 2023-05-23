{

  nixConfig = {
    extra-substituters = "https://horizon.cachix.org";
    extra-trusted-public-keys = "horizon.cachix.org-1:MeEEDRhRZTgv/FFGCv3479/dmJDfJ82G6kfUDxMSAw0=";
  };

  inputs = {
    get-flake.url = "github:ursi/get-flake";
    flake-parts.url = "github:hercules-ci/flake-parts";
    horizon-gen-nix-flake-source = {
      url = "git+https://gitlab.horizon-haskell.net/haskell/horizon-gen-nix";
      flake = false;
    };
    horizon-shell-flake-source = {
      url = "git+https://gitlab.horizon-haskell.net/shells/horizon-shell";
      flake = false;
    };
    lint-utils.url = "git+https://gitlab.nixica.dev/nix/lint-utils";
    nixpkgs.url = "github:nixos/nixpkgs/haskell-updates";
  };

  outputs =
    inputs@
    { self
    , get-flake
    , flake-parts
    , horizon-gen-nix-flake-source
    , horizon-shell-flake-source
    , lint-utils
    , nixpkgs
    , ...
    }:
    flake-parts.lib.mkFlake { inherit inputs; }
      {
        systems = [
          "aarch64-darwin"
          "x86_64-darwin"
          "x86_64-linux"
        ];
        perSystem = { config, system, final, inputs', ... }:
          let
            pkgs = import inputs.nixpkgs { inherit system; };
            haskellLib = pkgs.haskell.lib.compose;
          in
          with haskellLib;
          with pkgs.lib;
          with pkgs.writers;
          let

            horizon-gen-nix-flake = get-flake horizon-gen-nix-flake-source;

            horizon-shell-flake = get-flake horizon-shell-flake-source;

            legacyPackages = (pkgs.callPackage (nixpkgs + /pkgs/development/haskell-modules) {
              buildHaskellPackages = pkgs.haskell.packages.ghc945;
              compilerConfig = pkgs.callPackage ./configuration/ghc.nix { inherit haskellLib; };
              configurationArm = { pkgs, haskellLib }: self: super: { };
              configurationCommon = import ./configuration/common.nix;
              configurationDarwin = { pkgs, haskellLib }: self: super: { };
              configurationNix = { pkgs, haskellLib }: self: super: { };
              ghc = pkgs.haskell.compiler.ghc945;
              inherit haskellLib;
              initialPackages = import ./initial-packages.nix;
              nonHackagePackages = self: super: { };
            }).extend (import ./configuration/hacking.nix);

            packages = filterAttrs (_: isDerivation) legacyPackages;

            horizon-shell = horizon-shell-flake.packages.${system}.default;

            nix-prefetch-ghc = writeBashBin "nix-prefetch-ghc" ''
              ${pkgs.nix-prefetch-git}/bin/nix-prefetch-git https://gitlab.haskell.org/ghc/ghc --fetch-submodules > ghc.json
            '';

            horizon-gen-nix = writeBashBin "horizon-gen-nix" ''
              ${horizon-gen-nix-flake.packages.${system}.default}/bin/horizon-gen-nix
            '';

          in
          {

            checks = with lint-utils.linters.${system}; {
              dhall-format = dhall-format { src = self; };
              nixpkgs-fmt = nixpkgs-fmt { src = self; find = "flake.nix"; };
              stylish-haskell = stylish-haskell { src = self; };
            };

            devShells.default = pkgs.mkShell {
              buildInputs = [
                horizon-shell
              ];
              shellHook = ''
                horizon-shell
                exit
              '';
            };
            devShells.alternate = pkgs.mkShell {
              buildInputs = [
                horizon-gen-nix
                nix-prefetch-ghc
              ];
            };

            inherit legacyPackages;

            inherit packages;

          };
      };
}
