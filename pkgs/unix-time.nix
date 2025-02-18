{ mkDerivation, QuickCheck, base, binary, bytestring, hspec
, hspec-discover, lib, old-locale, old-time, template-haskell, time
}:
mkDerivation {
  pname = "unix-time";
  version = "0.4.16";
  sha256 = "ace2a7126d7344feb3221680c556de7f28a969fb287d49bd4a2d7df18fe638e9";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [ base binary bytestring old-time ];
  testHaskellDepends = [
    base bytestring hspec old-locale old-time QuickCheck
    template-haskell time
  ];
  testToolDepends = [ hspec-discover ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  description = "Unix time parser/formatter and utilities";
  license = lib.licenses.bsd3;
  broken = false;
}