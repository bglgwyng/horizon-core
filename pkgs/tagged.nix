{ mkDerivation
, base
, deepseq
, fetchgit
, lib
, template-haskell
, transformers
}:
mkDerivation {
  pname = "tagged";
  version = "0.8.6.1";
  src = fetchgit {
    url = "https://github.com/locallycompact/tagged";
    sha256 = "0ivkcvjvc5b73l235fnqa1lfcifh7d1lw63kaax3jya99jd2xbrf";
    rev = "413d8be978c98bbe394d036217a2eb3cb2dd7a5a";
    fetchSubmodules = true;
  };
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    base
    deepseq
    template-haskell
    transformers
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "http://github.com/ekmett/tagged";
  description = "Haskell 98 phantom types to avoid unsafely passing dummy arguments";
  license = lib.licenses.bsd3;
  broken = false;
}
