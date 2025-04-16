{ mkDerivation, Cocoa, CoreServices, base, bytestring, cereal, lib
, mtl, text
}:
mkDerivation {
  pname = "hfsevents";
  version = "0.1.8";
  sha256 = "c4e410ee68bf40bb9ebe6595f903fe6bac9d6f58106f153141161591306c6f7b";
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