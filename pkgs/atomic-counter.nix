{ mkDerivation, QuickCheck, async, base, lib, primitive, stm, tasty
, tasty-bench, tasty-quickcheck
}:
mkDerivation {
  pname = "atomic-counter";
  version = "0.1.2.4";
  sha256 = "b101e8dedc66da051a16022287d9b05c2dcb2f54f973fb09298b3486cd63ec2f";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [ base ];
  testHaskellDepends = [
    async base QuickCheck tasty tasty-quickcheck
  ];
  benchmarkHaskellDepends = [
    async base primitive QuickCheck stm tasty tasty-bench
    tasty-quickcheck
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/sergv/atomic-counter";
  description = "Mutable counters that can be modified with atomic operatinos";
  license = lib.licenses.asl20;
  broken = false;
}