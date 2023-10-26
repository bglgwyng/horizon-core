{ self, nixpkgs, pkgs, ... }:

let
  ghcData = builtins.fromJSON (builtins.readFile "${self}/ghc.json");

  ghcSrc = import (nixpkgs + /pkgs/development/compilers/ghc/common-hadrian.nix) {
    version = "9.8.1";
    inherit (ghcData) rev sha256;
  };

  ghc = pkgs.callPackage ghcSrc {
    ghcFlavour = "release";
    xattr = null;
    autoSignDarwinBinariesHook = null;
    bootPkgs = pkgs.haskell.packages.ghc947;
    buildTargetLlvmPackages = pkgs.llvmPackages_16;
    llvmPackages = pkgs.llvmPackages_16;
  };

in ghc
