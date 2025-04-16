{ mkDerivation, HUnit, QuickCheck, base, base-orphans, deepseq
, hashable, lib, random, tagged, tasty, tasty-hunit
, tasty-quickcheck, template-haskell, time
}:
mkDerivation {
  pname = "time-compat";
  version = "1.9.8";
  sha256 = "502ef8694a5b131b47c0e5df2e9053d005a3b345b30f5225af04f081d3ef5cf0";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    base base-orphans deepseq hashable template-haskell time
  ];
  testHaskellDepends = [
    base deepseq hashable HUnit QuickCheck random tagged tasty
    tasty-hunit tasty-quickcheck template-haskell time
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/haskellari/time-compat";
  description = "Compatibility package for time";
  license = lib.licenses.bsd3;
  broken = false;
}