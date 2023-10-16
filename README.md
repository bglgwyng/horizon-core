# Horizon Haskell Platform Core

[horizon-haskell.net](https://horizon-haskell.net).

Horizon is a haskell package set targetting new builds of GHC.

This is the core subset required to bootstrap horizon-gen-nix.

## Package Set Policy

This package set has the following policy:

* GHC will advance as often as possible.

* Nonversioned locations (git, unversioned tarballs) are permitted to allow
  GHC to advance.

* The following applications must always build:
  * cabal-install
  * cabal2nix
  * horizon-gen-nix
  * hpack
  * jailbreak-cabal
  * sydtest

* The following applications are scheduled to be added as requirements to this set.
  * flake-to-gitlab-ci
  * feedback

## Updating the Package Set

The package set is generated from the `horizon.dhall`. You can edit this in one
of two ways: manually using a text edit, or programatically using
`horizon-shell`. Bumping GHC is done separately.

### Manual

The package set is generated from the `horizon.dhall` using `horizon-gen-nix` in the
development flake.

```
nix run develop/#horizon-gen-nix
```

### Programmmatic

To use `horizon-shell`.

```
nix run develop/#horizon-shell
```

See the in-shell help for usage.

### GHC

```
nix-prefetch-git https://gitlab.haskell.org/ghc/ghc --fetch-submodules > ghc.json
```

## Tweaking & Hacking

If you need to do additional manual overrides to the nix code, such as
`addPkgconfigDepends`, edit the `configuration/common.nix` overlay, which is
applied over the generated derivations.

If you need to nullify libraries, use the `configuration/hacking.nix` overlay.
Try to leave a note as to why this library has been nullified.

## Feedback

To build all packages, run

```
nix run develop/#feedback -- build
```
