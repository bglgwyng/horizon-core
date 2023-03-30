{ mkDerivation, base, fetchgit, lib, transformers }:
mkDerivation {
  pname = "monads-tf";
  version = "0.1.0.3";
  src = fetchgit {
    url = "https://gitlab.rescue.horizon-haskell.net/hackage/monads-tf";
    sha256 = "1iijmcxvxypgrdfkf04rbg90rq7r6rqzm17sm33z394zkmzas7f9";
    rev = "136c1725fdf3db5be69dec9d4a43da6dcf6f3674";
    fetchSubmodules = true;
  };
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [ base transformers ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  description = "Monad classes, using type families";
  license = lib.licenses.bsd3;
  broken = false;
}