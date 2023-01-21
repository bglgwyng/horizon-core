{ mkDerivation, array, base, fetchgit, lib }:
mkDerivation {
  pname = "happy-grammar";
  version = "1.21.0";
  src = fetchgit {
    url = "https://github.com/locallycompact/happy/";
    sha256 = "0dh9sb0c1zbzqsqrsqmif6q679py07gqr2djry8fyzf821j35v1h";
    rev = "af7454d189d1835ec97abd26026453ba23365fac";
    fetchSubmodules = true;
  };
  postUnpack = "sourceRoot+=/packages/grammar/; echo source root reset to $sourceRoot";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [ array base ];
  enableLibraryProfiling = false;
  enableExecutableProfiling = false;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://www.haskell.org/happy/";
  description = "happy's Grammar datatype";
  license = lib.licenses.bsd2;
  broken = false;
}
