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
    lint-utils.url = "git+https://gitlab.homotopic.tech/nix/lint-utils";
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
    let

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

      horizonSystemToHadrianFlavor = {
        "x86_64-linux" = "release";
        "x86_64-linux-ghc-prof" = "release+profiled_ghc+no_dynamic_ghc+no_split_sections";
      };

      horizonSystemToRealSystem = {
        "x86_64-linux" = "x86_64-linux";
        "x86_64-linux-ghc-prof" = "x86_64-linux";
      };

      horizonSystemToOverrideCabal = {
        "x86_64-linux" = (_: { });
        "x86_64-linux-ghc-prof" = (old: {
          buildFlags = (old.buildFlags or [ ]) ++ profFlags;
          postInstall = (old.postInstall or "") ++ eventlogScript;
        });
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
            haskellLib = pkgs.haskell.lib.compose;
          in
          with haskellLib;
          with pkgs.lib;
          with pkgs.writers;
          let

            horizon-gen-nix-flake = get-flake horizon-gen-nix-flake-source;

            horizon-shell-flake = get-flake horizon-shell-flake-source;

            ghcData = builtins.fromJSON (builtins.readFile "${self}/ghc.json");

            ghcHEADSrc = import (nixpkgs + /pkgs/development/compilers/ghc/common-hadrian.nix) {
              version = "9.7";
              rev = ghcData.rev;
              sha256 = ghcData.sha256;
            };

            ghcHEAD = pkgs.callPackage ghcHEADSrc {
              ghcFlavour = horizonSystemToHadrianFlavor.${system};
              xattr = null;
              autoSignDarwinBinariesHook = null;
              bootPkgs = pkgs.haskell.packages.ghc944;
              buildTargetLlvmPackages = pkgs.llvmPackages_7;
              llvmPackages = pkgs.llvmPackages_7;
            };

            buildHorizonLegacyPackages = (pkgs.callPackage (nixpkgs + /pkgs/development/haskell-modules) {
              buildHaskellPackages = pkgs.haskell.packages.ghc961;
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


            horizonLegacyPackages = (pkgs.callPackage (nixpkgs + /pkgs/development/haskell-modules) {
              buildHaskellPackages = buildHorizonLegacyPackages;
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

            packageFun = name: pkg:
              if name == "ghc" then pkg else
              overrideCabal horizonSystemToOverrideCabal.${realSystem} (doHaddock pkg);

            horizonPackages = builtins.mapAttrs packageFun (filterAttrs (_: isDerivation) horizonLegacyPackages);

            legacyPackages = horizonLegacyPackages.extend (final: prev: {
              # all-packages-hoogle = prev.ghcWithHoogle (p: attrValues horizonPackages);
            });

            packages = filterAttrs (_: isDerivation) legacyPackages;

            runCommandGhc = { pkgs, shell, name, script }:
              let
                i = pkgs.runCommand "ghci-init" { } ''
                  cat > $out <<END
                    ${builtins.readFile shell.passthru.ghci-init.outPath}
                    ${script}
                '';
              in
              pkgs.writers.writeBashBin name ''
                exec env GHCRTS="-c" HOME="$home" REALHOME="$HOME" ${shell.passthru.ghc}/bin/ghc ${shell.passthru.args} -e ":script ${i}"
              '';

            horizon-shell = horizon-shell-flake.packages.${realSystem}.default;

            nix-prefetch-ghc = writeBashBin "nix-prefetch-ghc" ''
              ${pkgs.nix-prefetch-git}/bin/nix-prefetech-git https://gitlab.haskell.org/ghc/ghc --fetch-submodules > ghc.json
            '';

            horizon-gen-nix = writeBashBin "horizon-gen-nix" ''
              "${horizon-gen-nix-flake.packages.${realSystem}.default}/bin/horizon-gen-nix https://gitlab.haskell.org/ghc/ghc --fetch-submodules > ghc.json
            '';

            tryToUpgradeEverything = runCommandGhc { inherit pkgs; shell = horizon-shell; name = "tryToUpgradeEverything"; script = "tryToUpgradeEverything"; };

          in
          {

            checks = with lint-utils.linters.${realSystem}; {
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
                tryToUpgradeEverything
              ];
            };

            inherit legacyPackages;

            inherit packages;

          };
      };
}
