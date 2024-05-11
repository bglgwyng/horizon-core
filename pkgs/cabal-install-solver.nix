{ mkDerivation, Cabal, Cabal-syntax, array, base, bytestring
, containers, directory, edit-distance, fetchgit, filepath, lib
, mtl, network-uri, pretty, tasty, tasty-hunit, tasty-quickcheck
, text, transformers
}:
mkDerivation {
  pname = "cabal-install-solver";
  version = "3.11.0.0";
  src = fetchgit {
    url = "https://github.com/haskell/cabal";
    sha256 = "06njfn6glpi9kjy47y4mr3mma22xa01f7hgpk5gfy8rsd5icph25";
    rev = "56fb1dc9baa20b079eb0fa84ccafb284a6e91d41";
    fetchSubmodules = true;
  };
  postUnpack = "sourceRoot+=/cabal-install-solver/; echo source root reset to $sourceRoot";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    array base bytestring Cabal Cabal-syntax containers directory
    edit-distance filepath mtl network-uri pretty text transformers
  ];
  testHaskellDepends = [
    base Cabal Cabal-syntax tasty tasty-hunit tasty-quickcheck
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "http://www.haskell.org/cabal/";
  description = "The command-line interface for Cabal and Hackage";
  license = lib.licenses.bsd3;
  broken = false;
}