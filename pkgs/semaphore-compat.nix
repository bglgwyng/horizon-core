{ mkDerivation, base, exceptions, lib, unix }:
mkDerivation {
  pname = "semaphore-compat";
  version = "1.0.0";
  sha256 = "1c6e6fab021c2ccee5d86112fb1c0bd016d15e0cf70c489dae5fb5ec156ed9e2";
  revision = "2";
  editedCabalFile = "17abqbz6swzwilbfiv6rr6p8j81w4x9hr5vmx5pa6284liv61xx8";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [ base exceptions unix ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://gitlab.haskell.org/ghc/semaphore-compat";
  description = "Cross-platform abstraction for system semaphores";
  license = lib.licenses.bsd3;
  broken = false;
}