{ mkDerivation, OneTuple, QuickCheck, base, base-compat
, foldable1-classes-compat, ghc-prim, hspec, hspec-discover, lib
}:
mkDerivation {
  pname = "base-compat-batteries";
  version = "0.13.1";
  sha256 = "3e525b51a1db32a0d5d826ee3000e8436aa142505f24467737b9519545a7a802";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    base base-compat foldable1-classes-compat ghc-prim OneTuple
  ];
  testHaskellDepends = [ base hspec QuickCheck ];
  testToolDepends = [ hspec-discover ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  description = "base-compat with extra batteries";
  license = lib.licenses.mit;
  broken = false;
}