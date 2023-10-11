{ mkDerivation, QuickCheck, base, lib }:
mkDerivation {
  pname = "split";
  version = "0.2.4";
  sha256 = "749fe300d0f30eb19b28c2633b3330d5565f642e29d5397974507d796beb31b3";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [ base ];
  testHaskellDepends = [ base QuickCheck ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  description = "Combinator library for splitting lists";
  license = lib.licenses.bsd3;
  broken = false;
}