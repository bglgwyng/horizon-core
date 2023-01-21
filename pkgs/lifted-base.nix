{ mkDerivation, base, lib, monad-control, transformers-base }:
mkDerivation {
  pname = "lifted-base";
  version = "0.2.3.12";
  sha256 = "c134a95f56750aae806e38957bb03c59627cda16034af9e00a02b699474317c5";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [ base monad-control transformers-base ];
  enableLibraryProfiling = false;
  enableExecutableProfiling = false;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/basvandijk/lifted-base";
  description = "lifted IO operations from the base library";
  license = lib.licenses.bsd3;
  broken = false;
}
