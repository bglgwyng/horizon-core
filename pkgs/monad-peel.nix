{ mkDerivation, HUnit, base, extensible-exceptions, fetchgit, lib
, test-framework, test-framework-hunit, transformers
}:
mkDerivation {
  pname = "monad-peel";
  version = "0.2.1.2";
  src = fetchgit {
    url = "https://gitlab.rescue.horizon-haskell.net/hackage/monad-peel";
    sha256 = "0nq9jmwlik4lllrgdv9jbwcmanhzs4fzrlwxivpp11k4wqyc0fn0";
    rev = "ba2b59bf74d10c3e3d460efa0009629e03e49726";
    fetchSubmodules = true;
  };
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    base extensible-exceptions transformers
  ];
  testHaskellDepends = [
    base extensible-exceptions HUnit test-framework
    test-framework-hunit transformers
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "http://andersk.mit.edu/haskell/monad-peel/";
  description = "Lift control operations like exception catching through monad transformers";
  license = lib.licenses.bsd3;
  broken = false;
}