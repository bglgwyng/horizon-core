# Horizon Haskell Platform Core

[horizon-haskell.net](https://horizon-haskell.net).

Horizon is a haskell package set targetting new builds of GHC.

This is the core subset required to bootstrap horizon-gen-nix.

## Updating the package set

The package set is generated from the `horizon.dhall` using the following command:

```
nix run 'git+https://gitlab.horizon-haskell.net/haskell/horizon-gen-nix?ref=refs/tags/0.10.0'
```

If you need to do additional manual overrides to the nix code, such as
`addPkgconfigDepends`, edit the `configuration.nix` overlay, which is applied
afterwards.

## Programmmatic Updates

To use `horizon-shell`.

```
nix run 'git+https://gitlab.horizon-haskell.net/shells/horizon-shell?ref=refs/tags/0.0.7'
```

See the in-shell help for usage.

## Using the profiling shells

You can get a profiling shell like so

```
nix develop .#devShells.x86_64-linux-ghc-prof.lens.env
```

This comes equipped with a profiling enabled GHC
and the lens dependencies.

Now clone the lens source from the internet and run

```
cabal build lens --ghc-options="+RTS -p -lt -RTS"
```
