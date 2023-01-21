{ mkDerivation
, base
, bytestring
, containers
, directory
, filepath
, lib
, primitive
, syb
, template-haskell
, text
, th-abstraction
, th-orphans
}:
mkDerivation {
  pname = "th-utilities";
  version = "0.2.5.0";
  sha256 = "4a0742a525e0ef22c993f1b6b693312bddcefe3afed9b6c519372d82931b97e1";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    base
    bytestring
    containers
    directory
    filepath
    primitive
    syb
    template-haskell
    text
    th-abstraction
    th-orphans
  ];
  enableLibraryProfiling = false;
  enableExecutableProfiling = false;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/fpco/th-utilities#readme";
  description = "Collection of useful functions for use with Template Haskell";
  license = lib.licenses.mit;
  broken = false;
}
