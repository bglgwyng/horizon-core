{ mkDerivation
, base
, criterion-measurement
, deepseq
, fetchgit
, ghc
, lib
, mtl
, process
, split
, temporary
}:
mkDerivation {
  pname = "weigh";
  version = "0.0.17";
  src = fetchgit {
    url = "https://github.com/locallycompact/weigh";
    sha256 = "1ljv0437q13z1mwg5kp7srw6xwgfy0ljxrrk5pgq3jwzw8k8r512";
    rev = "601a661542ae0846506642d0a10080e7b28f0c4a";
    fetchSubmodules = true;
  };
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    base
    criterion-measurement
    deepseq
    ghc
    mtl
    process
    split
    temporary
  ];
  testHaskellDepends = [ base deepseq ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/fpco/weigh#readme";
  description = "Measure allocations of a Haskell functions/values";
  license = lib.licenses.bsd3;
  broken = false;
}
