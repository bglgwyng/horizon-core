{ mkDerivation, QuickCheck, base, directory, filepath, hspec-meta
, lib, mockery
}:
mkDerivation {
  pname = "hspec-discover";
  version = "2.11.9";
  sha256 = "176644f3ce2b2e6d3c17b4c0906eb66d365c3f007bc31d47adc11e9bcd049414";
  isLibrary = true;
  isExecutable = true;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [ base directory filepath ];
  executableHaskellDepends = [ base directory filepath ];
  testHaskellDepends = [
    base directory filepath hspec-meta mockery QuickCheck
  ];
  testToolDepends = [ hspec-meta ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://hspec.github.io/";
  description = "Automatically discover and run Hspec tests";
  license = lib.licenses.mit;
  broken = false;
}