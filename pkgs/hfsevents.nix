{ mkDerivation, Cocoa, CoreServices, base, bytestring, cereal, lib
, mtl, text
}:
mkDerivation {
  pname = "hfsevents";
  version = "0.1.7";
  sha256 = "e90a44fe076bd5112f261123bf22d910c09a189c2e623efe95c2b1e17878bf97";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [ base bytestring cereal mtl text ];
  librarySystemDepends = [ Cocoa ];
  libraryToolDepends = [ CoreServices ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "http://github.com/luite/hfsevents";
  description = "File/folder watching for OS X";
  license = lib.licenses.bsd3;
  broken = false;
}