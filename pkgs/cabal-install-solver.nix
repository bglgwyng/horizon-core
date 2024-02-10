{ mkDerivation, Cabal, Cabal-syntax, array, base, bytestring
, containers, edit-distance, fetchgit, filepath, lib, mtl, pretty
, tasty, tasty-hunit, tasty-quickcheck, text, transformers
}:
mkDerivation {
  pname = "cabal-install-solver";
  version = "3.11.0.0";
  src = fetchgit {
    url = "https://github.com/haskell/cabal";
    sha256 = "1lj3gb8p7xby33ifc0mcx4bsph3kir7d875izlb83fs9v4qsd0v7";
    rev = "5a67423c98b745a442c48a717b3a696a765ad535";
    fetchSubmodules = true;
  };
  postUnpack = "sourceRoot+=/cabal-install-solver/; echo source root reset to $sourceRoot";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    array base bytestring Cabal Cabal-syntax containers edit-distance
    filepath mtl pretty text transformers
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