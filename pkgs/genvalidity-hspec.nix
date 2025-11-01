{ mkDerivation, QuickCheck, base, genvalidity, genvalidity-property
, hspec, hspec-core, lib, transformers, validity
}:
mkDerivation {
  pname = "genvalidity-hspec";
  version = "1.0.0.4";
  sha256 = "52ff12372d7233489235238708e3a95198e49bef441aa557ffe7c3d17c98387d";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    base genvalidity genvalidity-property hspec hspec-core QuickCheck
    transformers validity
  ];
  testHaskellDepends = [
    base genvalidity hspec hspec-core QuickCheck
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/NorfairKing/validity#readme";
  description = "Standard spec's for GenValidity instances";
  license = lib.licenses.mit;
  broken = false;
}