{ mkDerivation
, array
, base
, fetchgit
, happy-codegen-common
, happy-grammar
, happy-tabular
, lib
}:
mkDerivation {
  pname = "happy-backend-lalr";
  version = "1.21.0";
  src = fetchgit {
    url = "https://github.com/locallycompact/happy/";
    sha256 = "0dh9sb0c1zbzqsqrsqmif6q679py07gqr2djry8fyzf821j35v1h";
    rev = "af7454d189d1835ec97abd26026453ba23365fac";
    fetchSubmodules = true;
  };
  postUnpack = "sourceRoot+=/packages/backend-lalr/; echo source root reset to $sourceRoot";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = true;
  libraryHaskellDepends = [
    array
    base
    happy-codegen-common
    happy-grammar
    happy-tabular
  ];
  enableLibraryProfiling = false;
  enableExecutableProfiling = false;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://www.haskell.org/happy/";
  description = "A table-based backend for happy";
  license = lib.licenses.bsd2;
  broken = false;
}
