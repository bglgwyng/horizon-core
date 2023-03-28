{ mkDerivation, array, base, fetchgit, lib }:
mkDerivation {
  pname = "happy-codegen-common";
  version = "1.21.0";
  src = fetchgit {
    url = "https://github.com/haskell/happy";
    sha256 = "0hslv4b7pnw7g18dmaqhw94p087cy1ql9m5csaykqjl1w4k4ba6w";
    rev = "de9b68cb2982502f96a6acbca5275e2db618f0db";
    fetchSubmodules = true;
  };
  postUnpack = "sourceRoot+=/packages/codegen-common/; echo source root reset to $sourceRoot";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [ array base ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://www.haskell.org/happy/";
  description = "Definitions for any code generator for Happy";
  license = lib.licenses.bsd2;
  broken = false;
}