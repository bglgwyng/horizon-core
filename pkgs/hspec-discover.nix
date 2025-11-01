{ mkDerivation, QuickCheck, base, directory, filepath, hspec-meta
, lib, mockery
}:
mkDerivation {
  pname = "hspec-discover";
  version = "2.11.14";
  sha256 = "8d6717b205a26e31b22e70f6cf8badb32203264ed9ca7c3c87992e062cb543ae";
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