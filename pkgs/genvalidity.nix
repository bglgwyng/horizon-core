{ mkDerivation, QuickCheck, base, hspec, hspec-core, lib, random
, validity
}:
mkDerivation {
  pname = "genvalidity";
  version = "1.1.1.0";
  sha256 = "0e30a4abeb568fb278b7d8768ec5455ef17c571e01955a1febc9ad2774be7d50";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [ base QuickCheck random validity ];
  testHaskellDepends = [ base hspec hspec-core QuickCheck ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/NorfairKing/validity#readme";
  description = "Testing utilities for the validity library";
  license = lib.licenses.mit;
  broken = false;
}