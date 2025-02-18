{ mkDerivation, base, containers, lib, mtl }:
mkDerivation {
  pname = "data-default";
  version = "0.8.0.0";
  sha256 = "23f20e3089976fee1670077b745746219a25290bd5e654320c8af6aedf72dd31";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [ base containers ];
  testHaskellDepends = [ base containers mtl ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  description = "A class for types with a default value";
  license = lib.licenses.bsd3;
  broken = false;
}