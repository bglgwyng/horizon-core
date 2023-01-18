{ mkDerivation
, HUnit
, base
, bytestring
, containers
, deepseq
, doctest
, fetchgit
, lib
, tasty
, tasty-hunit
, tasty-quickcheck
, text
, vector
}:
mkDerivation {
  pname = "pgp-wordlist";
  version = "0.1.0.2";
  src = fetchgit {
    url = "https://github.com/Topsii/pgp-wordlist";
    sha256 = "1n6wf85302hv19gy4h0gpzn5cscnb10mw9fyn85yiaxasn1508aq";
    rev = "214304abc2b9b1213e6ea0f4bcc6f0b8033ada22";
    fetchSubmodules = true;
  };
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [ base bytestring containers text vector ];
  testHaskellDepends = [
    base
    bytestring
    deepseq
    doctest
    HUnit
    tasty
    tasty-hunit
    tasty-quickcheck
    text
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/quchen/pgp-wordlist";
  description = "Translate between binary data and a human-readable collection of words";
  license = lib.licenses.bsd3;
  broken = false;
}
