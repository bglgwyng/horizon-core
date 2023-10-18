{ mkDerivation, QuickCheck, aeson, base, bytestring, deepseq
, exceptions, filepath, genvalidity, genvalidity-hspec
, genvalidity-property, hashable, hspec, lib, mtl, template-haskell
, text, validity
}:
mkDerivation {
  pname = "path";
  version = "0.9.5";
  sha256 = "2d3fd700915feefa74a86fafb1a2bcf24bf8e3f6536c029d2d117e5869dcc433";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    aeson base deepseq exceptions filepath hashable template-haskell
    text
  ];
  testHaskellDepends = [
    aeson base bytestring filepath genvalidity genvalidity-hspec
    genvalidity-property hspec mtl QuickCheck template-haskell validity
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  description = "Support for well-typed paths";
  license = lib.licenses.bsd3;
  broken = false;
}