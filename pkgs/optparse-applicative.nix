{ mkDerivation, QuickCheck, base, lib, prettyprinter
, prettyprinter-ansi-terminal, process, transformers
, transformers-compat
}:
mkDerivation {
  pname = "optparse-applicative";
  version = "0.18.0.0";
  sha256 = "d20d0b1a663bd6c7262668cf223f98c00b951c94cbd4837e3c2d9025c692b5c7";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    base prettyprinter prettyprinter-ansi-terminal process transformers
    transformers-compat
  ];
  testHaskellDepends = [ base QuickCheck ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/pcapriotti/optparse-applicative";
  description = "Utilities and combinators for parsing command line options";
  license = lib.licenses.bsd3;
  broken = false;
}