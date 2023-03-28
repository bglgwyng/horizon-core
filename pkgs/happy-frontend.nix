{ mkDerivation, array, base, containers, fetchgit
, happy-codegen-common, happy-grammar, lib, mtl, transformers
}:
mkDerivation {
  pname = "happy-frontend";
  version = "1.21.0";
  src = fetchgit {
    url = "https://github.com/haskell/happy";
    sha256 = "0hslv4b7pnw7g18dmaqhw94p087cy1ql9m5csaykqjl1w4k4ba6w";
    rev = "de9b68cb2982502f96a6acbca5275e2db618f0db";
    fetchSubmodules = true;
  };
  postUnpack = "sourceRoot+=/packages/frontend/; echo source root reset to $sourceRoot";
  configureFlags = [ "-f-bootstrap" ];
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    array base containers happy-codegen-common happy-grammar mtl
    transformers
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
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