{

  nixConfig = {
    extra-substituters = "https://horizon.cachix.org";
    extra-trusted-public-keys = "horizon.cachix.org-1:MeEEDRhRZTgv/FFGCv3479/dmJDfJ82G6kfUDxMSAw0=";
  };

  inputs = {
    get-flake.url = "github:ursi/get-flake";
    flake-parts.url = "github:hercules-ci/flake-parts";
    horizon-core = {
      url = "git+https://gitlab.homotopic.tech/horizon/horizon-core";
      flake = false;
    };
    horizon-gen-nix = {
      url = "git+https://gitlab.homotopic.tech/horizon/horizon-gen-nix?ref=refs/tags/0.6.1";
      flake = false;
    };
    lint-utils.url = "git+https://gitlab.homotopic.tech/nix/lint-utils";
    nixpkgs.url = "github:nixos/nixpkgs/haskell-updates";
  };

  outputs =
    inputs@
    { self
    , get-flake
    , flake-parts
    , lint-utils
    , nixpkgs
    , ...
    }:
    let

      horizonSystemToHadrianFlavor = {
        "x86_64-linux" = "release";
        "x86_64-linux-ghc-prof" = "release+profiled_ghc+no_dynamic_ghc+no_split_sections";
      };

      horizonSystemToRealSystem = {
        "x86_64-linux" = "x86_64-linux";
        "x86_64-linux-ghc-prof" = "x86_64-linux";
      };

    in
    flake-parts.lib.mkFlake { inherit inputs; }
      {
        systems = [
          "x86_64-linux"
          "x86_64-linux-ghc-prof"
        ];
        perSystem = { config, system, final, inputs', ... }:
          let
            realSystem = horizonSystemToRealSystem.${system};
            pkgs = import inputs.nixpkgs { system = realSystem; };
          in
          with pkgs.lib;
          with pkgs.writers;
          with lint-utils.writers.${realSystem};
          let

            horizon-core-prev = get-flake inputs.horizon-core;

            horizon-gen-nix-flake = get-flake inputs.horizon-gen-nix;

            horizon-gen-nix = writeBashBin "horizon-gen-nix" ''
              ${horizon-gen-nix-flake.packages.${realSystem}.default}/bin/horizon-gen-nix;
              ${pkgs.nixpkgs-fmt}/bin/nixpkgs-fmt pkgs/*
              ${pkgs.nixpkgs-fmt}/bin/nixpkgs-fmt initial-packages.nix
            '';

            haskellLib = pkgs.haskell.lib.compose;

            ghcHEADSrc = import (nixpkgs + /pkgs/development/compilers/ghc/common-hadrian.nix) {
              version = "9.7.20230314";
              rev = "ee17001e54c3c6adccc5e3b67b629655c14da43a";
              sha256 = "sha256-0ZMF5S98kk/0SgwsN/AhDMbLJL7K+6OsNwlESiBzCKQ=";
            };

            ghcHEAD = pkgs.callPackage ghcHEADSrc {
              ghcFlavour = horizonSystemToHadrianFlavor.${system};
              xattr = null;
              autoSignDarwinBinariesHook = null;
              bootPkgs = pkgs.haskell.packages.ghc924Binary;
              buildTargetLlvmPackages = pkgs.llvmPackages_7;
              llvmPackages = pkgs.llvmPackages_7;
            };

            legacyPackages-Stage0 = pkgs.callPackage (nixpkgs + /pkgs/development/haskell-modules) {
              buildHaskellPackages = horizon-core-prev.legacyPackages.${realSystem};
              compilerConfig = pkgs.callPackage ./configuration-ghc.nix { inherit haskellLib; };
              configurationArm = { pkgs, haskellLib }: self: super: { };
              configurationCommon = import ./configuration.nix;
              configurationDarwin = { pkgs, haskellLib }: self: super: { };
              configurationNix = { pkgs, haskellLib }: self: super: { };
              ghc = ghcHEAD;
              inherit haskellLib;
              initialPackages = import ./initial-packages.nix;
              nonHackagePackages = self: super: { };
            };

            legacyPackages = pkgs.callPackage (nixpkgs + /pkgs/development/haskell-modules) {
              buildHaskellPackages = legacyPackages-Stage0;
              compilerConfig = pkgs.callPackage ./configuration-ghc.nix { inherit haskellLib; };
              configurationArm = { pkgs, haskellLib }: self: super: { };
              configurationCommon = import ./configuration.nix;
              configurationDarwin = { pkgs, haskellLib }: self: super: { };
              configurationNix = { pkgs, haskellLib }: self: super: { };
              ghc = ghcHEAD;
              inherit haskellLib;
              initialPackages = import ./initial-packages.nix;
              nonHackagePackages = self: super: { };
            };


            packages = filterAttrs
              (n: v: v != null
                && builtins.typeOf v == "set"
                && pkgs.lib.hasAttr "type" v
                && v.type == "derivation"
                && v.meta.broken == false)
              legacyPackages;

            devShells = mapAttrs (_: x: x.env) (filterAttrs (_: v: v.pname != "ghc") packages);

            run-impure-tests = writePorcelainOrDieBin {
              name = "run-impure-tests";
              src = ./.;
              command = ''
                export PATH=$PATH:${pkgs.nix-prefetch-git}/bin:${pkgs.cabal-install}/bin
                cabal update
                rm pkgs -rf && nix run .#horizon-gen-nix;
                nixpkgs-fmt pkgs/*
              '';
              advice = "Try removing the offending packages from pkgs/ and running nix run .#horizon-gen-nix";
            };

            run-impure-tests-app = {
              type = "app";
              program = "${run-impure-tests}/bin/run-impure-tests";
            };

            procex = import ./shell/default.nix { haskellPackages = horizon-core-prev.legacyPackages.${system}; inherit (pkgs) runCommand writeShellScriptBin; };

          in
          {

            apps = {

              horizon-gen-nix = {
                type = "app";
                program = "${horizon-gen-nix}/bin/horizon-gen-nix";
              };

              procex = {
                type = "app";
                program = "${procex}/bin/procex-shell";
              };

              run-impure-tests = run-impure-tests-app;
            };

            checks = with lint-utils.linters.${realSystem}; {
              dhall-format = dhall-format { src = self; };
              nixpkgs-fmt = nixpkgs-fmt { src = self; };
              stylish-haskell = stylish-haskell { src = self; };
            };

            inherit devShells;

            inherit legacyPackages;

            inherit packages;

          };
      };
}
