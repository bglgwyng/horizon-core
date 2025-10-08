{ mkDerivation, HUnit, PSQueue, QuickCheck, base, criterion
, deepseq, hashable, lib, random, tagged, tasty, tasty-hunit
, tasty-quickcheck
}:
mkDerivation {
  pname = "psqueues";
  version = "0.2.8.2";
  sha256 = "f63b46f1361956deb679792ef0bcf110a10c4f1d3060180dfae801599407794e";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [ base deepseq hashable ];
  testHaskellDepends = [
    base deepseq hashable HUnit QuickCheck tagged tasty tasty-hunit
    tasty-quickcheck
  ];
  benchmarkHaskellDepends = [
    base criterion deepseq hashable PSQueue random
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  description = "Pure priority search queues";
  license = lib.licenses.bsd3;
  broken = false;
}