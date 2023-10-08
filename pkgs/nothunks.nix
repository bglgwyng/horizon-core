{ mkDerivation, base, bytestring, containers, fetchgit, ghc-heap
, ghc-prim, hedgehog, lib, random, stm, tasty, tasty-hedgehog, text
, time, vector
}:
mkDerivation {
  pname = "nothunks";
  version = "0.1.4";
  src = fetchgit {
    url = "https://github.com/locallycompact/nothunks";
    sha256 = "10nw64rckvlnd5b53585an1ywr8mnf27zwj8rzakabmsy1i11g32";
    rev = "98d5169f85cf74d65ca5705538cf9e7685d7536b";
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