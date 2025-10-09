{ mkDerivation, base, lib }:
mkDerivation {
  pname = "microlens";
  version = "0.5.0.0";
  sha256 = "04608e891112af94eb218b602e5edd5efa58bee9016764df914fa0bdb814bf65";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [ base ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "http://github.com/stevenfontanella/microlens";
  description = "A tiny lens library with no dependencies";
  license = lib.licenses.bsd3;
  broken = false;
}