{ pkgs, ... }:

with pkgs.haskell.lib.compose;

self: name: v: v
