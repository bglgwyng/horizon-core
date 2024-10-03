{ mkDerivation, HUnit, PSQueue, QuickCheck, array, base, containers
, criterion, deepseq, ghc-prim, hashable, lib, mtl, random, tagged
, tasty, tasty-hunit, tasty-quickcheck, unordered-containers
}:
mkDerivation {
  pname = "psqueues";
  version = "0.2.8.0";
  sha256 = "b36de238414845d5f0e8e521154e670b2129a21b98070a02fd6b7c873b46e462";
  revision = "1";
  editedCabalFile = "0yp0i8fkm0gczdgki0qmvcnj5wvrfxjcs7cpmm4ifi9z857l9dy6";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [ base deepseq ghc-prim hashable ];
  testHaskellDepends = [
    array base deepseq ghc-prim hashable HUnit QuickCheck tagged tasty
    tasty-hunit tasty-quickcheck
  ];
  benchmarkHaskellDepends = [
    base containers criterion deepseq ghc-prim hashable mtl PSQueue
    random unordered-containers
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