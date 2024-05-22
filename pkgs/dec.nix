{ mkDerivation, base, boring, lib }:
mkDerivation {
  pname = "dec";
  version = "0.0.6";
  sha256 = "fb153694d1c7f8b271b20c4394b05f6d66d0211df78c3649dced878567b27f2d";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [ base boring ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/phadej/dec";
  description = "Decidable propositions";
  license = lib.licenses.bsd3;
  broken = false;
}