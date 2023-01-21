{ mkDerivation
, Cabal
, Cabal-syntax
, base
, fetchgit
, lib
, tree-diff
}:
mkDerivation {
  pname = "Cabal-tree-diff";
  version = "3.9.0.0";
  src = fetchgit {
    url = "https://gitlab.haskell.org/ghc/packages/Cabal";
    sha256 = "02wfpglr6q4nfg23gd0rzm49yb92d7vgwm7qhz3hl7x7ynj6n4c2";
    rev = "fff7a9819a530a7cbb29dad924313b3c15a4f4be";
    fetchSubmodules = true;
  };
  postUnpack = "sourceRoot+=/Cabal-tree-diff/; echo source root reset to $sourceRoot";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [ base Cabal Cabal-syntax tree-diff ];
  enableLibraryProfiling = false;
  enableExecutableProfiling = false;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  description = "QuickCheck instances for types in Cabal";
  license = "unknown";
  broken = false;
}
