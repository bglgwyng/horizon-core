{ mkDerivation, QuickCheck, base, base-compat, ghc-prim, hspec
, hspec-discover, lib
}:
mkDerivation {
  pname = "base-compat-batteries";
  version = "0.14.0";
  sha256 = "3ae8a5f1fd168099718566cec3a94bd1f400af9827f97be25ae9e4c6fdd9abe3";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [ base base-compat ghc-prim ];
  testHaskellDepends = [ base hspec QuickCheck ];
  testToolDepends = [ hspec-discover ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  description = "base-compat with extra batteries";
  license = lib.licenses.mit;
  broken = false;
}