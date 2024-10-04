{ mkDerivation, QuickCheck, base, hspec, hspec-discover, lib
, pretty-simple, psqueues, text, unix-time
}:
mkDerivation {
  pname = "network-control";
  version = "0.1.3";
  sha256 = "bb7b799705f252e35b1387442bef38177db4ebd059737a5f659767e72e7f7a32";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [ base psqueues unix-time ];
  testHaskellDepends = [ base hspec pretty-simple QuickCheck text ];
  testToolDepends = [ hspec-discover ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  description = "Library to control network protocols";
  license = lib.licenses.bsd3;
  broken = false;
}