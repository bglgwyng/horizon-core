{ mkDerivation, QuickCheck, array, base, containers, lib, mtl
, random, syb
}:
mkDerivation {
  pname = "ChasingBottoms";
  version = "1.3.1.16";
  sha256 = "3575c5ca4c84923d26834da855eee4e762e52d70963570d2dd98b8ac5000ef23";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    base containers mtl QuickCheck random syb
  ];
  testHaskellDepends = [
    array base containers mtl QuickCheck random syb
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  description = "For testing partial and infinite values";
  license = lib.licenses.mit;
  broken = false;
}