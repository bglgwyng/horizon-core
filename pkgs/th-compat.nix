{ mkDerivation, base, base-compat, fetchgit, hspec, hspec-discover
, lib, mtl, template-haskell
}:
mkDerivation {
  pname = "th-compat";
  version = "0.1.4";
  src = fetchgit {
    url = "https://github.com/haskell-compat/th-compat";
    sha256 = "0w7gjy2assyggzhr8005msl7g3hwz6aw1s6swgnv5xn3wfwk4ixs";
    rev = "f704cf647354a175b27fdb4509a40c1dc8d8b48a";
    fetchSubmodules = true;
  };
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [ base template-haskell ];
  testHaskellDepends = [
    base base-compat hspec mtl template-haskell
  ];
  testToolDepends = [ hspec-discover ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/haskell-compat/th-compat";
  description = "Backward- (and forward-)compatible Quote and Code types";
  license = lib.licenses.bsd3;
  broken = false;
}