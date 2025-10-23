{ mkDerivation, QuickCheck, base, lib, prettyprinter
, prettyprinter-ansi-terminal, process, text, transformers
}:
mkDerivation {
  pname = "optparse-applicative";
  version = "0.19.0.0";
  sha256 = "cf16aeefd821730c7738447fa7c6b7ada7ca1c9cc25400d64ef283294d345871";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    base prettyprinter prettyprinter-ansi-terminal process text
    transformers
  ];
  testHaskellDepends = [ base QuickCheck ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/pcapriotti/optparse-applicative";
  description = "Utilities and combinators for parsing command line options";
  license = lib.licenses.bsd3;
  broken = false;
}