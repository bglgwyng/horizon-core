# Horizon Haskell horizon-core

Core Haskell package set for the Horizon toolchain (lts/ghc-9.10.x)

## Package Set Policy

The following things are always expected to be here:

* cabal-install
* cabal2nix
* dhall
* hoogle
* horizon-gen-nix
* sydtest

## Updating the Package Set

Generating the nix expressions for the package set is a two step process.

1. Edit the `horizon.dhall` file.
2. Generate the nix expressions with [`horizon-gen-nix`](https://gitlab.horizon-haskell.net/haskell/horizon-gen-nix):

```
nix run git+https://gitlab.horizon-haskell.net/haskell/horizon-gen-nix?ref=refs/tags/0.14.0
```

## Building and Testing

To build all packages, use [`omnix`](https://github.com/juspay/omnix):

```
om ci run
```

