{ haskellLib, ... }:

with haskellLib;

final: prev: {

  bifunctors = overrideCabal
    (_:
      {
        patches = [
          ./patches/bifunctors/01.patch
        ];
      })
    prev.bifunctors;

  cmdargs = overrideCabal
    (_:
      {
        patches = [
          ./patches/cmdargs/01.patch
        ];
      })
    prev.cmdargs;

  deriving-compat = overrideCabal
    (_:
      {
        patches = [
          ./patches/deriving-compat/01.patch
        ];
      })
    prev.deriving-compat;

  doctest-parallel = overrideCabal
    (_:
      {
        patches = [
          ./patches/doctest-parallel/01.patch
        ];
      })
    prev.doctest-parallel;

  extra = overrideCabal
    (_:
      {
        patches = [
          ./patches/extra/01.patch
        ];
      })
    prev.extra;

  fingertree-psqueue = overrideCabal
    (_:
      {
        patches = [
          ./patches/fingertree-psqueue/01.patch
        ];
      })
    prev.fingertree-psqueue;

  free = overrideCabal
    (_:
      {
        patches = [
          ./patches/free/01.patch
        ];
      })
    prev.free;

  hashable = overrideCabal
    (_:
      {
        patches = [
          ./patches/hashable/01.patch
        ];
      })
    prev.hashable;

  haskell-src-meta = overrideCabal
    (_:
      {
        patches = [
          ./patches/haskell-src-meta/01.patch
        ];
      })
    prev.haskell-src-meta;

  hpack = overrideCabal
    (_:
      {
        patches = [
          ./patches/hpack/01.patch
        ];
      })
    prev.hpack;

  invariant = overrideCabal
    (_:
      {
        patches = [
          ./patches/invariant/01.patch
        ];
      })
    prev.invariant;

  language-haskell-extract = overrideCabal
    (_:
      {
        patches = [
          ./patches/language-haskell-extract/01.patch
        ];
      })
    prev.language-haskell-extract;

  lens = overrideCabal
    (_:
      {
        patches = [
          ./patches/lens/01.patch
        ];
      })
    prev.lens;

  lens-family-th = overrideCabal
    (_:
      {
        patches = [
          ./patches/lens-family-th/01.patch
        ];
      })
    prev.lens-family-th;

  pgp-wordlist = overrideCabal
    (_:
      {
        patches = [
          ./patches/pgp-wordlist/01.patch
        ];
      })
    prev.pgp-wordlist;

  rebase = overrideCabal
    (_:
      {
        patches = [
          ./patches/rebase/01.patch
        ];
      })
    prev.rebase;

  reflection = overrideCabal
    (_:
      {
        patches = [
          ./patches/reflection/01.patch
        ];
      })
    prev.reflection;

  semirings = overrideCabal
    (_:
      {
        patches = [
          ./patches/semirings/01.patch
        ];
      })
    prev.semirings;

  th-compat = overrideCabal
    (_:
      {
        patches = [
          ./patches/th-compat/01.patch
        ];
      })
    prev.th-compat;

  th-utilities = overrideCabal
    (_:
      {
        patches = [
          ./patches/th-utilities/01.patch
        ];
      })
    prev.th-utilities;

  vector-th-unbox = overrideCabal
    (_:
      {
        patches = [
          ./patches/vector-th-unbox/01.patch
        ];
      })
    prev.vector-th-unbox;

}