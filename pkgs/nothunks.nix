{ mkDerivation, base, bytestring, containers, fetchgit, ghc-heap
, ghc-prim, hedgehog, lib, random, stm, tasty, tasty-hedgehog, text
, time, vector
}:
mkDerivation {
  pname = "nothunks";
  version = "0.1.4";
  src = fetchgit {
    url = "https://github.com/locallycompact/nothunks";
    sha256 = "0ia4zysnz4vq8cajcq7zk6jwwf4ywzj2nk5qmkrrms8mf40ym5fl";
    rev = "ba109a2572943bb218f4e247d1b320c0af6cf426";
    fetchSubmodules = true;
  };
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    base bytestring containers ghc-heap stm text time vector
  ];
  testHaskellDepends = [
    base containers ghc-prim hedgehog random stm tasty tasty-hedgehog
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  description = "Examine values for unexpected thunks";
  license = lib.licenses.asl20;
  broken = false;
}