# Horizon Haskell Platform Core

[horizon-haskell.net](https://horizon-haskell.net).

Horizon is a haskell package set targetting new builds of GHC.

This is the core subset required to bootstrap horizon-gen-nix.

## Package Set Policy

This package set has the following policy:

* GHC will advance as often as possible.
* Nonversioned locations (git, unversioned tarballs) are permitted to allow
  GHC to advance.
* The following packages must always build:
  * horizon-gen-nix
  * horizon-spec
  * horizon-spec-lens
  * horizon-spec-pretty
  * jailbreak-cabal
  * sydtest

## Updating the Package Set

The package set is generated from the `horizon.dhall`. You can edit this in one
of two ways: manually using a text edit, or programatically using
`horizon-shell`. Bumping GHC is done separately.

### Manual

The package set is generated from the `horizon.dhall` using the following command:

```
nix run 'git+https://gitlab.horizon-haskell.net/haskell/horizon-gen-nix?ref=refs/tags/0.10.0'
```

If you need to do additional manual overrides to the nix code, such as
`addPkgconfigDepends`, edit the `configuration.nix` overlay, which is applied
afterwards.

### Programmmatic

To use `horizon-shell`.

```
nix develop
```

See the in-shell help for usage.

### GHC

```
nix-prefetch-git https://gitlab.haskell.org/ghc/ghc --fetch-submodules > ghc.json
```

## Using the profiling shells

You can get a profiling shell like so

```
nix develop .#packages.x86_64-linux-ghc-prof.lens.env
```

This comes equipped with a profiling enabled GHC
and the lens dependencies.

Now clone the lens source from the internet and run

```
cabal build lens --ghc-options="+RTS -p -lt -RTS"
```

## Tweaking

If you need to do additional manual overrides to the nix code, such as
`addPkgconfigDepends`, edit the `configuration/common.nix` overlay, which is
applied last.

## Hacking

If you need to nullify libraries, use the `configuration/hacking.nix` overlay.
Try to leave a note as to why this library has been nullified.
