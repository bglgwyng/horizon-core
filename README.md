# Horizon Haskell (Core Package Set)

[horizon-haskell.net](https://horizon-haskell.net).

horizon-core is a package set built from scratch with all the
libraries required to bootstrap horizon-gen-nix. This is the
base package set that all other package sets inherit from.

The following things are always expected to be here:

* cabal-install
* cabal2nix
* dhall
* dhall-docs
* dhall-nixpkgs
* feedback
* foliage
* hoogle
* horizon-gen-nix
* hpack
* jailbreak-cabal
* sydtest

We currently maintain branches of this repository for

* GHC 9.12.x: master
- GHC 9.10.x: lts/ghc-9.10.x
* GHC 9.8.x: lts/ghc-9.8.x
* GHC 9.6.x: lts/ghc-9.6.x

## Updating the Package Set

Generating the nix expressions for the package set is a two step process.

1. Edit the `horizon.dhall` file.
2. Generate the nix expressions with

```
nix run develop/#horizon-gen-nix -- -jN
```

You can edit the `horizon.dhall` file in one of two ways: manually using a text
editor, or programatically using `horizon-shell`.

If you want to bumping everything listed in the `horizon.dhall` file to the latest
bounds, run

```
nix run develop/#try-to-upgrade-everything
```

### Using horizon-shell.

To use `horizon-shell`.

```
nix run develop/#horizon-shell
```

This is a haskell interpreter with a few shortcut functions available. Running
`tryToUpgradeEverything` will poll hackage for any potential updates and add
them to the dhall file. This will only modify the dhall, not the nix
expressions. You must remember to run `nix run develop/#horizon-gen-nix`
afterwards.

To quickly add a new package to the dhall, use the `addHackage` function. For example
`addHackage "optics"`.

## Tweaking & Hacking

If you need to do additional manual overrides to the nix code, such as
`addPkgconfigDepends`, edit the `configuration/common.nix` overlay, which is
applied over the generated derivations.

## Feedback

To build all packages, run

```
nix run develop/#feedback -- build
```

## Hoogle

To get a hoogle instance for the entire package set, you can run:

```
nix run .#apps.x86_64-linux.run-hoogle
```
