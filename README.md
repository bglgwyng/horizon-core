# Haskell Horizon Platform Core

[horizon-haskell.net](https://horizon-haskell.net).

Horizon is a haskell package set targetting new builds of GHC.

This is the core subset required to bootstrap horizon-gen-nix.

## Updating the package set

The package set is generated from the `horizon.dhall` using the following command:

```
nix run .#horizon-gen-nix
```

This will generate both the packages folder and the package set file. If you
want to regenerate a particular package in the packages folder, delete that file
from the packages folder. To regenerate the entire package set from scratch,
delete the packages folder.

If you need to do additional manual overrides to the nix code, such as
`addPkgconfigDepends`, edit the `configuration.nix` overlay, which is applied
afterwards.

## Using the profiling shells

You can get a profiling shell like so

```
nix develop .#devShells.x86_64-linux-ghc-prof.lens
```

This comes equipped with a profiling enabled GHC
and the lens dependencies.

Now clone the lens source from the internet and run

```
cabal build lens --ghc-options="+RTS -p -lt -RTS"
```
