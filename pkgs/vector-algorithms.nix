{ mkDerivation, QuickCheck, base, bitvec, bytestring, containers
, lib, mwc-random, primitive, vector
}:
mkDerivation {
  pname = "vector-algorithms";
  version = "0.9.0.2";
  sha256 = "82ee0d0cb8734944781d3cac186cc2fe45aac7859b2af365f2f8ea32a17a253a";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    base bitvec bytestring primitive vector
  ];
  testHaskellDepends = [
    base bytestring containers QuickCheck vector
  ];
  benchmarkHaskellDepends = [ base mwc-random vector ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/erikd/vector-algorithms/";
  description = "Efficient algorithms for vector arrays";
  license = lib.licenses.bsd3;
  broken = false;
}