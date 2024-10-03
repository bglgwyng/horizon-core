{ mkDerivation, QuickCheck, base, boring, dec, deepseq, hashable
, inspection-testing, lib, some, tagged, universe-base
}:
mkDerivation {
  pname = "fin";
  version = "0.3.1";
  sha256 = "20806741ec64a0001a652f99237d3a36d7821b0852013076688680dc107928f9";
  revision = "1";
  editedCabalFile = "1q6hq4m95b89ig3c21p36ng904vj84r5ga3brj589ifs068lpvv4";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    base boring dec deepseq hashable QuickCheck some universe-base
  ];
  testHaskellDepends = [ base inspection-testing tagged ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/phadej/vec";
  description = "Nat and Fin: peano naturals and finite numbers";
  license = lib.licenses.bsd3;
  broken = false;
}