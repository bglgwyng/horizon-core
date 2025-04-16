{ mkDerivation, HUnit, QuickCheck, base, bytestring, containers
, deepseq, fetchgit, foldl, gauge, hashable, hspec, hspec-discover
, lib, mwc-random, split, text, transformers, unordered-containers
, vector, vector-algorithms
}:
mkDerivation {
  pname = "mono-traversable";
  version = "1.0.21.0";
  src = fetchgit {
    url = "https://github.com/jcmartin/mono-traversable";
    sha256 = "1nlp5x1i3brfn5yihmjz95s02mm2jkax067ps69xxws0s21qgxj1";
    rev = "f671b92b3addddebd54535bae68c3b5921d756e0";
    fetchSubmodules = true;
  };
  postUnpack = "sourceRoot+=/mono-traversable/; echo source root reset to $sourceRoot";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    base bytestring containers hashable split text transformers
    unordered-containers vector vector-algorithms
  ];
  testHaskellDepends = [
    base bytestring containers foldl hspec HUnit QuickCheck text
    transformers unordered-containers vector
  ];
  testToolDepends = [ hspec-discover ];
  benchmarkHaskellDepends = [
    base bytestring containers deepseq gauge mwc-random text vector
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/snoyberg/mono-traversable#readme";
  description = "Type classes for mapping, folding, and traversing monomorphic containers";
  license = lib.licenses.mit;
  broken = false;
}