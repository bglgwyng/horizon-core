{ mkDerivation, Cabal, Cabal-syntax, QuickCheck, base, bytestring
, fetchgit, lib
}:
mkDerivation {
  pname = "Cabal-QuickCheck";
  version = "3.10.1.0";
  src = fetchgit {
    url = "https://gitlab.haskell.org/ghc/packages/Cabal";
    sha256 = "19fy5sviph8gdsis0hjvw7blk23h1qm49397m5z22bbrhfjp0w97";
    rev = "15a0010461c3d181f30fbbf5980bf75945d6df2a";
    fetchSubmodules = true;
  };
  postUnpack = "sourceRoot+=/Cabal-QuickCheck/; echo source root reset to $sourceRoot";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    base bytestring Cabal Cabal-syntax QuickCheck
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  description = "QuickCheck instances for types in Cabal";
  license = "unknown";
  broken = false;
}