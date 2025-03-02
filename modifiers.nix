{ pkgs, ... }:

with pkgs.lib;

_: n: v: pkgs.haskell.lib.dontJailbreak v
