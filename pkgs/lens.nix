{ mkDerivation
, array
, assoc
, base
, base-orphans
, bifunctors
, bytestring
, call-stack
, comonad
, containers
, contravariant
, distributive
, exceptions
, filepath
, free
, ghc-prim
, hashable
, indexed-traversable
, indexed-traversable-instances
, kan-extensions
, lib
, mtl
, parallel
, profunctors
, reflection
, semigroupoids
, strict
, tagged
, template-haskell
, text
, th-abstraction
, these
, transformers
, transformers-compat
, unordered-containers
, vector
}:
mkDerivation {
  pname = "lens";
  version = "5.2";
  sha256 = "b33e2ebede468d9e8acb79d20bb5a5947fc3bec13cc39b122aa131c5e6dcd188";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    array
    assoc
    base
    base-orphans
    bifunctors
    bytestring
    call-stack
    comonad
    containers
    contravariant
    distributive
    exceptions
    filepath
    free
    ghc-prim
    hashable
    indexed-traversable
    indexed-traversable-instances
    kan-extensions
    mtl
    parallel
    profunctors
    reflection
    semigroupoids
    strict
    tagged
    template-haskell
    text
    th-abstraction
    these
    transformers
    transformers-compat
    unordered-containers
    vector
  ];
  enableLibraryProfiling = false;
  enableExecutableProfiling = false;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "http://github.com/ekmett/lens/";
  description = "Lenses, Folds and Traversals";
  license = lib.licenses.bsd2;
  broken = false;
}
