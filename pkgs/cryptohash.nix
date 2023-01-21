{ mkDerivation
, base
, byteable
, bytestring
, cryptonite
, ghc-prim
, lib
, memory
}:
mkDerivation {
  pname = "cryptohash";
  version = "0.11.9";
  sha256 = "c28f847fc1fcd65b6eea2e74a100300af940919f04bb21d391f6a773968f22fb";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    base
    byteable
    bytestring
    cryptonite
    ghc-prim
    memory
  ];
  enableLibraryProfiling = false;
  enableExecutableProfiling = false;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "http://github.com/vincenthz/hs-cryptohash";
  description = "collection of crypto hashes, fast, pure and practical";
  license = lib.licenses.bsd3;
  broken = false;
}
