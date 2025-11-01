{ mkDerivation, HUnit, QuickCheck, base, bytestring, deepseq
, directory, hspec, hspec-discover, lib, stm, temporary
}:
mkDerivation {
  pname = "network";
  version = "3.2.8.0";
  sha256 = "51788e5eeb7d77264f260acd48df8055a4dbc2477e8d634a8493677bb15c5fc8";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [ base bytestring deepseq directory stm ];
  testHaskellDepends = [
    base bytestring directory hspec HUnit QuickCheck temporary
  ];
  testToolDepends = [ hspec-discover ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/haskell/network";
  description = "Low-level networking interface";
  license = lib.licenses.bsd3;
  broken = false;
}