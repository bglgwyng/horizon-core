{ mkDerivation, Cabal, Cabal-syntax, array, base, bytestring
, containers, edit-distance, fetchgit, filepath, lib, mtl, pretty
, tasty, tasty-hunit, tasty-quickcheck, transformers
}:
mkDerivation {
  pname = "cabal-install-solver";
  version = "3.11.0.0";
  src = fetchgit {
    url = "https://github.com/haskell/cabal";
    sha256 = "1pwqn7bic3fiha1sj8jv5695i0f9ahc9zrqyi474bni6aspkp5jr";
    rev = "a0d815c4773a9d7aa0f48cc5bd08947d282dc917";
    fetchSubmodules = true;
  };
  postUnpack = "sourceRoot+=/cabal-install-solver/; echo source root reset to $sourceRoot";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    array base bytestring Cabal Cabal-syntax containers edit-distance
    filepath mtl pretty transformers
  ];
  testHaskellDepends = [
    base Cabal Cabal-syntax tasty tasty-hunit tasty-quickcheck
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "http://www.haskell.org/cabal/";
  description = "The command-line interface for Cabal and Hackage";
  license = lib.licenses.bsd3;
  broken = false;
}