{ mkDerivation, HUnit, QuickCheck, array, base, bytestring
, containers, deepseq, dlist, fmlist, lib, random, text
, utf8-string, vector
}:
mkDerivation {
  pname = "ListLike";
  version = "4.7.8.1";
  sha256 = "7e1105435765067f912b7d02a85d648db5e20bd8802735018fd53a059df52182";
  revision = "2";
  editedCabalFile = "0bdj0m0wjxzkrhdjdmaazgh7hwgvdjmnjsawyn83pjl6l36ygmxh";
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
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "http://github.com/ddssff/listlike";
  description = "Generalized support for list-like structures";
  license = lib.licenses.bsd3;
  broken = false;
}