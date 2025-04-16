{ pkgs, haskellLib }:

final: prev: {

  rdtsc = null;

  hfsevents = prev.callPackage ../pkgs/hfsevents.nix {
    Cocoa = pkgs.darwin.apple_sdk.frameworks.Cocoa;
    CoreServices = pkgs.darwin.apple_sdk.frameworks.CoreServices;
  };

  hinotify = final.hfsevents;

  procex = null;

}

