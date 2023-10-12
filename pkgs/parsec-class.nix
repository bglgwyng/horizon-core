{ mkDerivation, base, fetchgit, lib, parsec }:
mkDerivation {
  pname = "parsec-class";
  version = "1.0.0.0";
  src = fetchgit {
    url = "https://github.com/locallycompact/parsec-class";
    sha256 = "0hr6abqb2dy9qr0q7vxrr0kyyf7sp0kw5p93dazw0gqsxcnlljh6";
    rev = "ae32d466afd6760828ccd2d53fe99de10d704903";
    fetchSubmodules = true;
  };
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [ base parsec ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/peti/parsec-class";
  description = "Class of types that can be constructed from their text representation";
  license = lib.licenses.mit;
  broken = false;
}