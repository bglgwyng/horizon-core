{ mkDerivation, HUnit, QuickCheck, array, base, bytestring
, containers, deepseq, dlist, fmlist, lib, random, text
, utf8-string, vector
}:
mkDerivation {
  pname = "ListLike";
  version = "4.7.8.3";
  sha256 = "14febee9bf5ed7f17a7d33e3e57308b161df3fb5b4c59e2c20142ef17e133836";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    array base bytestring containers deepseq dlist fmlist text
    utf8-string vector
  ];
  testHaskellDepends = [
    array base bytestring containers dlist fmlist HUnit QuickCheck
    random text utf8-string vector
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "http://github.com/ddssff/listlike";
  description = "Generalized support for list-like structures";
  license = lib.licenses.bsd3;
  broken = false;
}