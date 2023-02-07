{
  inputs = {
    get-flake.url = "github:ursi/get-flake";
    horizon-core = {
      url = "git+https://gitlab.homotopic.tech/horizon/horizon-core";
      flake = false;
    };
    lint-utils.url = "git+https://gitlab.homotopic.tech/nix/lint-utils";
    nixpkgs.url = "github:nixos/nixpkgs/haskell-updates";
  };

  outputs =
    inputs@
    { self
    , get-flake
    , flake-utils
    , horizon-core
    , lint-utils
    , nixpkgs
    , ...
    }:
    flake-utils.lib.eachSystem [ "x86_64-linux" ]
      (system:
      let
        pkgs = nixpkgs.legacyPackages.${system};
      in
      with pkgs.lib;
      with pkgs.writers;
      with lint-utils.writers.${system};
      let

        horizon-core-prev = get-flake horizon-core;

        horizon-gen-nix = writeBashBin "horizon-gen-nix" ''
          ${horizon-core-prev.legacyPackages.${system}.horizon-gen-nix}/bin/horizon-gen-nix;
          ${pkgs.nixpkgs-fmt}/bin/nixpkgs-fmt pkgs/*
          ${pkgs.nixpkgs-fmt}/bin/nixpkgs-fmt initial-packages.nix
        '';

        haskellLib = pkgs.haskell.lib.compose;

        ghcHEADSrc = import (nixpkgs + /pkgs/development/compilers/ghc/common-hadrian.nix) {
          version = "9.7.20230125";
          rev = "bc038c3bd45ee99db9fba23a823a906735740200";
          sha256 = "sha256-Y77JNe+ekAlQTYuOzTP5iaKCb6ziH8GxltPKnGOzAoE=";
        };

        ghcHEAD = pkgs.callPackage ghcHEADSrc {
          ghcFlavour = "release+profiled_ghc+no_dynamic_ghc+no_split_sections";
          xattr = null;
          autoSignDarwinBinariesHook = null;
          bootPkgs = pkgs.haskell.packages.ghc924Binary;
          buildTargetLlvmPackages = pkgs.llvmPackages_7;
          llvmPackages = pkgs.llvmPackages_7;
        };


        legacyPackages' = pkgs.callPackage (nixpkgs + /pkgs/development/haskell-modules) {
          buildHaskellPackages = pkgs.haskell.packages.ghcHEAD;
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
          buildHaskellPackages = legacyPackages';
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

        checks = with lint-utils.linters.${system}; {
          dhall-format = dhall-format { src = self; };
          nixpkgs-fmt = nixpkgs-fmt { src = self; };
          stylish-haskell = stylish-haskell { src = self; };
        };

        inherit devShells;

        inherit legacyPackages;

        inherit packages;

      });
}
