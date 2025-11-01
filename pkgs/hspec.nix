{ mkDerivation, QuickCheck, base, hspec-core, hspec-discover
, hspec-expectations, lib
}:
mkDerivation {
  pname = "hspec";
  version = "2.11.14";
  sha256 = "d1ac473b84a667378b5d5afeea63b494c760ec4a631d8608726714c36466ff8f";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    base hspec-core hspec-discover hspec-expectations QuickCheck
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://hspec.github.io/";
  description = "A Testing Framework for Haskell";
  license = lib.licenses.mit;
  broken = false;
}