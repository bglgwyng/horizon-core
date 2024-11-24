{ mkDerivation, HUnit, base, exceptions, hspec, hspec-discover, lib
, retry
}:
mkDerivation {
  pname = "auto-update";
  version = "0.2.4";
  sha256 = "06831fbfb29899457fef9842f9940f47193ece51edc9add2045a524f84e9cffd";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [ base ];
  testHaskellDepends = [ base exceptions hspec HUnit retry ];
  testToolDepends = [ hspec-discover ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/yesodweb/wai";
  description = "Efficiently run periodic, on-demand actions";
  license = lib.licenses.mit;
  broken = false;
}