{ mkDerivation, Diff, HUnit, base, containers, directory, filepath
, ghc, ghc-boot, ghc-paths, lib, mtl, silently, syb
}:
mkDerivation {
  pname = "ghc-exactprint";
  version = "1.14.0.0";
  sha256 = "eeff7c7356497f1bf0d630a724f9459ed9ffd073df24d0c76449d1ce6b6b81db";
  isLibrary = true;
  isExecutable = true;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [ base containers ghc ghc-boot mtl syb ];
  testHaskellDepends = [
    base containers Diff directory filepath ghc ghc-boot ghc-paths
    HUnit silently syb
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  description = "ExactPrint for GHC";
  license = lib.licenses.bsd3;
  broken = false;
}