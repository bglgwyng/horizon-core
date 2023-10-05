{ mkDerivation, Cabal, Cabal-syntax, QuickCheck, base, bytestring
, fetchgit, lib
}:
mkDerivation {
  pname = "Cabal-QuickCheck";
  version = "3.11.0.0";
  src = fetchgit {
    url = "https://gitlab.haskell.org/ghc/packages/Cabal";
    sha256 = "15ghyhsxhbhw92qq76qwfqkvmr4v2nzw5f965wl3s8cimi0cr1mz";
    rev = "bf52f18d9cf03e725158263b7d3ec5f7bef0bddb";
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