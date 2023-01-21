{ mkDerivation
, array
, base
, containers
, fetchgit
, happy-codegen-common
, happy-grammar
, lib
, mtl
, transformers
}:
mkDerivation {
  pname = "happy-frontend";
  version = "1.21.0";
  src = fetchgit {
    url = "https://github.com/locallycompact/happy/";
    sha256 = "0dh9sb0c1zbzqsqrsqmif6q679py07gqr2djry8fyzf821j35v1h";
    rev = "af7454d189d1835ec97abd26026453ba23365fac";
    fetchSubmodules = true;
  };
  postUnpack = "sourceRoot+=/packages/frontend/; echo source root reset to $sourceRoot";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    array
    base
    containers
    happy-codegen-common
    happy-grammar
    mtl
    transformers
  ];
  enableLibraryProfiling = false;
  enableExecutableProfiling = false;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://www.haskell.org/happy/";
  description = "A yacc-like frontend for happy";
  license = lib.licenses.bsd2;
  broken = false;
}
