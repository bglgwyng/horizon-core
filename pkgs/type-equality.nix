{ mkDerivation, base, lib }:
mkDerivation {
  pname = "type-equality";
  version = "1.0.1";
  sha256 = "2b098251d3aa9ffc01a605366974a8033c59ad59d7309cd55a05895c1ea8cdc9";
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
  homepage = "https://github.com/hesselink/type-equality";
  description = "Data.Type.Equality compat package";
  license = lib.licenses.bsd3;
  broken = false;
}