{ mkDerivation, base, data-default-class, lib, old-locale }:
mkDerivation {
  pname = "data-default-instances-old-locale";
  version = "0.0.1.2";
  sha256 = "708098ff0148b786141988858f09a1479b4b7a092e578ac0967d875be1c9b86f";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [ base data-default-class old-locale ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  description = "Default instances for types in old-locale";
  license = lib.licenses.bsd3;
  broken = false;
}