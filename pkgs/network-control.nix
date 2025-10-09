{ mkDerivation, QuickCheck, base, hspec, hspec-discover, lib
, pretty-simple, psqueues, text, unix-time
}:
mkDerivation {
  pname = "network-control";
  version = "0.1.7";
  sha256 = "05d40d381e5c72beefb209b7e82877b457fbca2880e60ed849bad480b6795b10";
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