{ mkDerivation, QuickCheck, base, hspec-core, hspec-discover
, hspec-expectations, lib
}:
mkDerivation {
  pname = "hspec";
  version = "2.11.5";
  sha256 = "fe7e564f39b7644d9b9c06f2aa3721e6413a4d5ff32ff0356a6d3cd4a5bb65ca";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    base hspec-core hspec-discover hspec-expectations QuickCheck
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://hspec.github.io/";
  description = "A Testing Framework for Haskell";
  license = lib.licenses.mit;
  broken = false;
}