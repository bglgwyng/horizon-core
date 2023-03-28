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
    horizon-shell-flake = {
      url = "git+https://gitlab.horizon-haskell.net/shells/horizon-shell?ref=refs/tags/0.0.8";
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
    , horizon-shell-flake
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

            horizon-shell = get-flake horizon-shell-flake;

            horizon-core-prev = get-flake inputs.horizon-core;

            haskellLib = pkgs.haskell.lib.compose;

            ghcHEADSrc = import (nixpkgs + /pkgs/development/compilers/ghc/common-hadrian.nix) {
              version = "9.7.20230327";
              rev = "e1fb56b24e2fe45a6f628f651bfc12b2b9743378";
              sha256 = "sha256-K3fpGuuubGD4lYXpkggiOpBrNQ+/9JzHb7wt2FeS7KM=";
            };

            ghcHEAD = pkgs.callPackage ghcHEADSrc {
              ghcFlavour = horizonSystemToHadrianFlavor.${system};
              xattr = null;
              autoSignDarwinBinariesHook = null;
              bootPkgs = pkgs.haskell.packages.ghc944;
              buildTargetLlvmPackages = pkgs.llvmPackages_7;
              llvmPackages = pkgs.llvmPackages_7;
            };

            legacyPackages-Stage0 = pkgs.callPackage (nixpkgs + /pkgs/development/haskell-modules) {
              buildHaskellPackages = horizon-core-prev.legacyPackages.${realSystem};
              compilerConfig = pkgs.callPackage ./configuration/ghc.nix { inherit haskellLib; };
              configurationArm = { pkgs, haskellLib }: self: super: { };
              configurationCommon = import ./configuration/common.nix;
              configurationDarwin = { pkgs, haskellLib }: self: super: { };
              configurationNix = { pkgs, haskellLib }: self: super: { };
              ghc = ghcHEAD;
              inherit haskellLib;
              initialPackages = import ./initial-packages.nix;
              nonHackagePackages = self: super: { };
            };

            legacyPackages = (pkgs.callPackage (nixpkgs + /pkgs/development/haskell-modules) {
              buildHaskellPackages = legacyPackages-Stage0;
              compilerConfig = pkgs.callPackage ./configuration/ghc.nix { inherit haskellLib; };
              configurationArm = { pkgs, haskellLib }: self: super: { };
              configurationCommon = import ./configuration/common.nix;
              configurationDarwin = { pkgs, haskellLib }: self: super: { };
              configurationNix = { pkgs, haskellLib }: self: super: { };
              ghc = ghcHEAD;
              inherit haskellLib;
              initialPackages = import ./initial-packages.nix;
              nonHackagePackages = self: super: { };
            }).extend (import ./configuration/hacking.nix);

            profFlags = [
              "--ghc-options=+RTS"
              "--ghc-options=-i0.05"
              "--ghc-options=-p"
              "--ghc-options=-s"
              "--ghc-options=-hc"
              "--ghc-options=-l-agu"
              "--ghc-options=-RTS"
            ];
            eventlogScript = ''
              mkdir -p $out/eventlogs
              cp *.eventlog $out/eventlogs
            '';
            packageFun = name: pkg:
              if name == "ghc" then pkg else
              pkgs.haskell.lib.overrideCabal pkg (old: {
                buildFlags = (old.buildFlags or [ ]) ++ (
                  if system == "x86_64-linux-ghc-prof"
                  then trace "WARNING: profiling buildFlags" profFlags
                  else [ ]
                );
                postInstall = (old.postInstall or "") +
                  (if system == "x86_64-linux-ghc-prof"
                  then trace "WARNING: profiling postInstall" eventlogScript
                  else ""
                  );
              });

            packages = builtins.mapAttrs packageFun (filterAttrs
              (n: v: v != null
                && builtins.typeOf v == "set"
                && pkgs.lib.hasAttr "type" v
                && v.type == "derivation"
                && v.meta.broken == false)
              legacyPackages);

          in
          {

            checks = with lint-utils.linters.${realSystem}; {
              dhall-format = dhall-format { src = self; };
              nixpkgs-fmt = nixpkgs-fmt { src = self; find = "flake.nix"; };
              stylish-haskell = stylish-haskell { src = self; };
            };

            devShells.default = pkgs.mkShell {
              buildInputs = [
                horizon-shell.packages.${realSystem}.default
              ];
              shellHook = ''
                horizon-shell
                exit
              '';
            };

            inherit legacyPackages;

            inherit packages;

          };
      };
}
