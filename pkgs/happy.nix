{ mkDerivation
, array
, base
, containers
, fetchgit
, happy-backend-glr
, happy-backend-lalr
, happy-codegen-common
, happy-frontend
, happy-grammar
, happy-tabular
, lib
, mtl
, process
}:
mkDerivation {
  pname = "happy";
  version = "1.21.0";
  src = fetchgit {
    url = "https://github.com/locallycompact/happy/";
    sha256 = "0dh9sb0c1zbzqsqrsqmif6q679py07gqr2djry8fyzf821j35v1h";
    rev = "af7454d189d1835ec97abd26026453ba23365fac";
    fetchSubmodules = true;
  };
  isLibrary = false;
  isExecutable = true;
  enableSeparateDataOutput = false;
  executableHaskellDepends = [
    array
    base
    containers
    happy-backend-glr
    happy-backend-lalr
    happy-codegen-common
    happy-frontend
    happy-grammar
    happy-tabular
    mtl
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
