{ mkDerivation, QuickCheck, base, doctest-exitcode-stdio
, doctest-lib, lib
}:
mkDerivation {
  pname = "utility-ht";
  version = "0.0.17.1";
  sha256 = "6bef48a0f8fc72ec748c7d0b5e94c80bcb135815ae2296a3d63d4b50a297ec0a";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [ base ];
  testHaskellDepends = [
    base doctest-exitcode-stdio doctest-lib QuickCheck
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  description = "Various small helper functions for Lists, Maybes, Tuples, Functions";
  license = lib.licenses.bsd3;
  broken = false;
}