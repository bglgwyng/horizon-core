{ pkgs, ... }:

with pkgs.haskell.lib.compose;

_: n: v: dontJailbreak v
