{ mkDerivation
, array
, base
, comonad
, containers
, contravariant
, distributive
, free
, lib
, mtl
, profunctors
, semigroupoids
, semigroups
, tagged
, transformers
, transformers-compat
, void
}:
mkDerivation {
  pname = "adjunctions";
  version = "4.4.2";
  sha256 = "147b5f8db810bca0ea8952ef974982ffc447cecd21f01e1ea1121df77e276518";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    array
    base
    comonad
    containers
    contravariant
    distributive
    free
    mtl
    profunctors
    semigroupoids
    semigroups
    tagged
    transformers
    transformers-compat
    void
  ];
  enableLibraryProfiling = false;
  enableExecutableProfiling = false;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "http://github.com/ekmett/adjunctions/";
  description = "Adjunctions and representable functors";
  license = lib.licenses.bsd3;
  broken = false;
}
