{ mkDerivation, QuickCheck, base, lib, tasty, tasty-hunit
, tasty-quickcheck
}:
mkDerivation {
  pname = "PSQueue";
  version = "1.2.2";
  sha256 = "d1966b4043f1a248dbcff8e3525fa4d24649984665b0d7197834d35ab976a8ca";
  revision = "1";
  editedCabalFile = "09wzjxijch5k4vdz1aa0pd1f385v9p6ajhwpvhz3mjkn025gjjja";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [ base ];
  testHaskellDepends = [
    base QuickCheck tasty tasty-hunit tasty-quickcheck
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  description = "Priority Search Queue";
  license = lib.licenses.bsd3;
  broken = false;
}