{ mkDerivation, HUnit, QuickCheck, ansi-terminal, array, base
, base-orphans, call-stack, deepseq, directory, fetchgit, filepath
, haskell-lexer, hspec-expectations, hspec-meta, lib, process
, quickcheck-io, random, setenv, silently, stm, temporary
, tf-random, time, transformers
}:
mkDerivation {
  pname = "hspec-core";
  version = "2.10.10";
  src = fetchgit {
    url = "https://github.com/locallycompact/hspec";
    sha256 = "1cwy2wb9d75wdx9n4jvg9l1s46hb55qlbb3rfndpwpbs04c7s1cb";
    rev = "2cb2180285718f12fff3567b43c654218268f184";
    fetchSubmodules = true;
  };
  postUnpack = "sourceRoot+=/hspec-core/; echo source root reset to $sourceRoot";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    ansi-terminal array base call-stack deepseq directory filepath
    haskell-lexer hspec-expectations HUnit process QuickCheck
    quickcheck-io random setenv stm tf-random time transformers
  ];
  testHaskellDepends = [
    ansi-terminal array base base-orphans call-stack deepseq directory
    filepath haskell-lexer hspec-expectations hspec-meta HUnit process
    QuickCheck quickcheck-io random setenv silently stm temporary
    tf-random time transformers
  ];
  testToolDepends = [ hspec-meta ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  testTarget = "--test-option=--skip --test-option='Test.Hspec.Core.Runner.hspecResult runs specs in parallel'";
  homepage = "https://hspec.github.io/";
  description = "A Testing Framework for Haskell";
  license = lib.licenses.mit;
  broken = false;
}