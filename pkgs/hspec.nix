{ mkDerivation, QuickCheck, base, hspec-core, hspec-discover
, hspec-expectations, lib
}:
mkDerivation {
  pname = "hspec";
  version = "2.11.11";
  sha256 = "e1fa5e5d4bfb26f6b5d8deecb5cbe9efcadce55aa5a4ac51963c01f680f35f91";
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