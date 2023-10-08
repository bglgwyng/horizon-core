{ mkDerivation, Cabal, Cabal-syntax, array, base, bytestring
, containers, edit-distance, fetchgit, filepath, lib, mtl, pretty
, tasty, tasty-hunit, tasty-quickcheck, transformers
}:
mkDerivation {
  pname = "cabal-install-solver";
  version = "3.10.2.0";
  src = fetchgit {
    url = "https://github.com/haskell/cabal";
    sha256 = "19fy5sviph8gdsis0hjvw7blk23h1qm49397m5z22bbrhfjp0w97";
    rev = "15a0010461c3d181f30fbbf5980bf75945d6df2a";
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
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "http://www.haskell.org/cabal/";
  description = "The command-line interface for Cabal and Hackage";
  license = lib.licenses.bsd3;
  broken = false;
}