{ mkDerivation, QuickCheck, base, ghc-prim, hspec, hspec-discover
, lib
}:
mkDerivation {
  pname = "base-orphans";
  version = "0.9.3";
  sha256 = "17a35079c8719014560c028d9805ec1301b900972adf212e00af23fe3ebfabd8";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [ base ghc-prim ];
  testHaskellDepends = [ base hspec QuickCheck ];
  testToolDepends = [ hspec-discover ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/haskell-compat/base-orphans#readme";
  description = "Backwards-compatible orphan instances for base";
  license = lib.licenses.mit;
  broken = false;
}