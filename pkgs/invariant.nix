{ mkDerivation, QuickCheck, StateVar, array, base, bifunctors
, comonad, containers, contravariant, ghc-prim, hspec
, hspec-discover, lib, profunctors, stm, tagged, template-haskell
, th-abstraction, transformers, transformers-compat
, unordered-containers
}:
mkDerivation {
  pname = "invariant";
  version = "0.6.2";
  sha256 = "c36485e8088a57e9df1a93881211a1c09e8920ce1b14bfa141cac9f75b7ee108";
  revision = "2";
  editedCabalFile = "1r5xajvz8ibicfaxdxsaxy21ag5sd0hdsy5n7dfb1lfknd1ssxnx";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    array base bifunctors comonad containers contravariant ghc-prim
    profunctors StateVar stm tagged template-haskell th-abstraction
    transformers transformers-compat unordered-containers
  ];
  testHaskellDepends = [ base hspec QuickCheck template-haskell ];
  testToolDepends = [ hspec-discover ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/nfrisby/invariant-functors";
  description = "Haskell98 invariant functors";
  license = lib.licenses.bsd2;
  broken = false;
}