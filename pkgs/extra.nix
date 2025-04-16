{ mkDerivation, QuickCheck, base, clock, directory, filepath, lib
, process, quickcheck-instances, time, unix
}:
mkDerivation {
  pname = "extra";
  version = "1.8";
  sha256 = "2fa4ce5eae50560bba80f1883913cf2ed52b3d87fd290dae27d838c94f5389a1";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    base clock directory filepath process time unix
  ];
  testHaskellDepends = [
    base directory filepath QuickCheck quickcheck-instances unix
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/ndmitchell/extra#readme";
  description = "Extra functions I use";
  license = lib.licenses.bsd3;
  broken = false;
}