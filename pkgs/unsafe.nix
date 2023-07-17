{ mkDerivation, base, lib }:
mkDerivation {
  pname = "unsafe";
  version = "0.0";
  sha256 = "df0a74ccf7b43956c1b5decd5580e235317d1f96a1bbd75e117fc21143ee8641";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = true;
  libraryHaskellDepends = [ base ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "http://code.haskell.org/~thielema/unsafe/";
  description = "Unified interface to unsafe functions";
  license = lib.licenses.bsd3;
  broken = false;
}