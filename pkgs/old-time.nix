{ mkDerivation, base, lib, old-locale }:
mkDerivation {
  pname = "old-time";
  version = "1.1.0.4";
  sha256 = "1e22eb7f7b924a676f52e317917b3b5eeceee11c74ef4bc609c0bcec624c166f";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [ base old-locale ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  description = "Time library";
  license = lib.licenses.bsd3;
  broken = false;
}