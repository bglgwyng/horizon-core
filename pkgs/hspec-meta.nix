{ mkDerivation, HUnit, QuickCheck, ansi-terminal, array, base
, call-stack, deepseq, directory, filepath, haskell-lexer
, hspec-expectations, lib, process, quickcheck-io, random, stm
, tf-random, time, transformers
}:
mkDerivation {
  pname = "hspec-meta";
  version = "2.11.5";
  sha256 = "8124af81c279c20b8738492290d28dd5ff648ed5496779606a1667decdd87d8a";
  isLibrary = true;
  isExecutable = true;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    ansi-terminal array base call-stack deepseq directory filepath
    haskell-lexer hspec-expectations HUnit process QuickCheck
    quickcheck-io random stm tf-random time transformers
  ];
  executableHaskellDepends = [
    ansi-terminal array base call-stack deepseq directory filepath
    haskell-lexer hspec-expectations HUnit process QuickCheck
    quickcheck-io random stm tf-random time transformers
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://hspec.github.io/";
  description = "A version of Hspec which is used to test Hspec itself";
  license = lib.licenses.mit;
  broken = false;
}