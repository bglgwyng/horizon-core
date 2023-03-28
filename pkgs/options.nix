{ mkDerivation, base, chell, chell-quickcheck, containers, fetchgit
, lib, monads-tf, transformers
}:
mkDerivation {
  pname = "options";
  version = "1.2.1.1";
  src = fetchgit {
    url = "https://gitlab.rescue.horizon-haskell.net/hackage/options";
    sha256 = "0mxjzal4sqlldlrxwd4iqbsqga6kjg0m8pzwvq5hksv8a4jxcnpp";
    rev = "6d98416737a3d67c1a7325b67b34ae2ac5ec2f44";
    fetchSubmodules = true;
  };
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [ base containers monads-tf transformers ];
  testHaskellDepends = [
    base chell chell-quickcheck containers monads-tf transformers
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://john-millikin.com/software/haskell-options/";
  description = "A powerful and easy-to-use command-line option parser";
  license = lib.licenses.mit;
  broken = false;
}