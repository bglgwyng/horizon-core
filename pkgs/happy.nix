{ mkDerivation, array, base, containers, fetchgit
, happy-backend-glr, happy-backend-lalr, happy-codegen-common
, happy-frontend, happy-grammar, happy-tabular, lib, mtl, process
}:
mkDerivation {
  pname = "happy";
  version = "1.21.0";
  src = fetchgit {
    url = "https://github.com/haskell/happy/";
    sha256 = "0hslv4b7pnw7g18dmaqhw94p087cy1ql9m5csaykqjl1w4k4ba6w";
    rev = "de9b68cb2982502f96a6acbca5275e2db618f0db";
    fetchSubmodules = true;
  };
  isLibrary = false;
  isExecutable = true;
  enableSeparateDataOutput = false;
  executableHaskellDepends = [
    array base containers happy-backend-glr happy-backend-lalr
    happy-codegen-common happy-frontend happy-grammar happy-tabular mtl
  ];
  testHaskellDepends = [ base process ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://www.haskell.org/happy/";
  description = "Happy is a parser generator for Haskell";
  license = lib.licenses.bsd2;
  broken = false;
}