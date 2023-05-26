{ mkDerivation, QuickCheck, base, directory, filepath, hspec-meta
, lib, mockery
}:
mkDerivation {
  pname = "hspec-discover";
  version = "2.11.0.1";
  sha256 = "a618ea3619494848fb23abaa4aee25ba4563449f3acab7513876be3f78c54ca1";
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
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://hspec.github.io/";
  description = "Automatically discover and run Hspec tests";
  license = lib.licenses.mit;
  broken = false;
}