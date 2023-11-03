{ mkDerivation, QuickCheck, base, directory, filepath, hspec-meta
, lib, mockery
}:
mkDerivation {
  pname = "hspec-discover";
  version = "2.11.7";
  sha256 = "2862b230bb45eb320dd985659b81b482de98f869f4ed88398555a6a7cd12d82a";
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