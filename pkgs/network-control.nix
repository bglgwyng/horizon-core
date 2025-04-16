{ mkDerivation, QuickCheck, base, hspec, hspec-discover, lib
, pretty-simple, psqueues, text, unix-time
}:
mkDerivation {
  pname = "network-control";
  version = "0.1.6";
  sha256 = "f4258aad1462015e741f1541425c14652d33faa305a6b9fe1fe7e8608da28fa1";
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