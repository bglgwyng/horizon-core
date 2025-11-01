{ mkDerivation, QuickCheck, base, binary, bytestring, hspec
, hspec-discover, lib, old-locale, old-time, template-haskell, time
}:
mkDerivation {
  pname = "unix-time";
  version = "0.4.17";
  sha256 = "f63a05be5dcc5ac8f72c26c9fef8dcc993638ca9b545b9bd69b8a3924c201f8c";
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