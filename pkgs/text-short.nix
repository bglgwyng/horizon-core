{ mkDerivation, base, binary, bytestring, deepseq, fetchgit
, ghc-prim, hashable, lib, tasty, tasty-hunit, tasty-quickcheck
, template-haskell, text
}:
mkDerivation {
  pname = "text-short";
  version = "0.1.5.1";
  src = fetchgit {
    url = "https://github.com/haskell-hvr/text-short";
    sha256 = "0gnc83q4a81rbimn242fxxin4fjyhwqbmdsc5irq893iw7ipqxrl";
    rev = "9c4c133afc0b0d284e9c61477dcb9a20862f49f8";
    fetchSubmodules = true;
  };
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    base binary bytestring deepseq ghc-prim hashable template-haskell
    text
  ];
  testHaskellDepends = [
    base binary bytestring tasty tasty-hunit tasty-quickcheck
    template-haskell text
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  description = "Memory-efficient representation of Unicode text strings";
  license = lib.licenses.bsd3;
  broken = false;
}