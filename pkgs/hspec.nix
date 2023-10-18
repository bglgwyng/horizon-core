{ mkDerivation, QuickCheck, base, hspec-core, hspec-discover
, hspec-expectations, lib
}:
mkDerivation {
  pname = "hspec";
  version = "2.11.6";
  sha256 = "57a052b09f615ee9cf4439df1f9003ab2b288a414b2790a54315feb8d3a8fa33";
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