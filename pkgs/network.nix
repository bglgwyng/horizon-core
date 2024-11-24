{ mkDerivation, HUnit, QuickCheck, base, bytestring, deepseq
, directory, hspec, hspec-discover, lib, stm, temporary
}:
mkDerivation {
  pname = "network";
  version = "3.2.6.0";
  sha256 = "dbd8a10456908294eb5ab9c522bf2da75444d958429a643a821464213698523e";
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