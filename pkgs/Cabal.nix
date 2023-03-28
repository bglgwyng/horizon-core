{ mkDerivation, Cabal-syntax, array, base, bytestring, containers
, deepseq, directory, fetchgit, filepath, lib, mtl, parsec, pretty
, process, text, time, transformers, unix
}:
mkDerivation {
  pname = "Cabal";
  version = "3.11.0.0";
  src = fetchgit {
    url = "https://gitlab.haskell.org/ghc/packages/Cabal";
    sha256 = "0hcmflfjiz0pv42lhvwh5096a6vbmmazihp0r9c2snrn5rzw2zm2";
    rev = "d53b4d46c51f5162e84765fd69d9c8806eea15b1";
    fetchSubmodules = true;
  };
  postUnpack = "sourceRoot+=/Cabal/; echo source root reset to $sourceRoot";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  setupHaskellDepends = [ mtl parsec ];
  libraryHaskellDepends = [
    array base bytestring Cabal-syntax containers deepseq directory
    filepath mtl parsec pretty process text time transformers unix
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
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