{ mkDerivation
, Cabal-syntax
, array
, base
, bytestring
, containers
, deepseq
, directory
, fetchgit
, filepath
, lib
, mtl
, parsec
, pretty
, process
, text
, time
, transformers
, unix
}:
mkDerivation {
  pname = "Cabal";
  version = "3.9.0.0";
  src = fetchgit {
    url = "https://gitlab.haskell.org/ghc/packages/Cabal";
    sha256 = "02wfpglr6q4nfg23gd0rzm49yb92d7vgwm7qhz3hl7x7ynj6n4c2";
    rev = "fff7a9819a530a7cbb29dad924313b3c15a4f4be";
    fetchSubmodules = true;
  };
  postUnpack = "sourceRoot+=/Cabal/; echo source root reset to $sourceRoot";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  setupHaskellDepends = [ mtl parsec ];
  libraryHaskellDepends = [
    array
    base
    bytestring
    Cabal-syntax
    containers
    deepseq
    directory
    filepath
    mtl
    parsec
    pretty
    process
    text
    time
    transformers
    unix
  ];
  enableLibraryProfiling = false;
  enableExecutableProfiling = false;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "http://www.haskell.org/cabal/";
  description = "A framework for packaging Haskell software";
  license = lib.licenses.bsd3;
  broken = false;
}
