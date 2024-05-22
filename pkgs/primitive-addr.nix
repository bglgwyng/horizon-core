{ mkDerivation, base, lib, primitive }:
mkDerivation {
  pname = "primitive-addr";
  version = "0.1.0.3";
  sha256 = "e2fc17b9921bdd55e6dcc494e1b87cd27ab1edd8cf338ee141e19cad69ed46af";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [ base primitive ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/byteverse/primitive-addr";
  description = "Addresses to unmanaged memory";
  license = lib.licenses.bsd3;
  broken = false;
}