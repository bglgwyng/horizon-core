{ mkDerivation, QuickCheck, array, base, bytestring
, case-insensitive, doctest, hspec, lib, quickcheck-instances, text
}:
mkDerivation {
  pname = "http-types";
  version = "0.12.4";
  sha256 = "4d4b1bb0cc817e5fef0c9c76c9647f69f4d300c45a105043493eff86381be549";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    array base bytestring case-insensitive text
  ];
  testHaskellDepends = [
    base bytestring doctest hspec QuickCheck quickcheck-instances text
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/Vlix/http-types";
  description = "Generic HTTP types for Haskell (for both client and server code)";
  license = lib.licenses.bsd3;
  broken = false;
}