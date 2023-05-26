{ mkDerivation, QuickCheck, ansi-wl-pprint, base, lib, process
, transformers, transformers-compat
}:
mkDerivation {
  pname = "optparse-applicative";
  version = "0.17.1.0";
  sha256 = "d179cb740139c55e6dada3c00efaea45f6853a1974d374668323bbbd07e0a5ef";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    ansi-wl-pprint base process transformers transformers-compat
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