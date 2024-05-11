{ mkDerivation, Cabal, Cabal-QuickCheck, Cabal-described
, Cabal-syntax, Cabal-tests, Cabal-tree-diff, HTTP, QuickCheck
, array, async, base, base16-bytestring, binary, bytestring
, cabal-install-solver, containers, cryptohash-sha256, directory
, echo, edit-distance, exceptions, fetchgit, filepath
, hackage-security, hashable, lib, lukko, mtl, network-uri
, open-browser, parsec, pretty, pretty-show, process, random
, regex-base, regex-posix, resolv, safe-exceptions
, semaphore-compat, stm, tagged, tar, tasty, tasty-expected-failure
, tasty-golden, tasty-hunit, tasty-quickcheck, text, time
, tree-diff, unix, zlib
}:
mkDerivation {
  pname = "cabal-install";
  version = "3.11.0.0";
  src = fetchgit {
    url = "https://github.com/haskell/cabal";
    sha256 = "06njfn6glpi9kjy47y4mr3mma22xa01f7hgpk5gfy8rsd5icph25";
    rev = "56fb1dc9baa20b079eb0fa84ccafb284a6e91d41";
    fetchSubmodules = true;
  };
  postUnpack = "sourceRoot+=/cabal-install/; echo source root reset to $sourceRoot";
  isLibrary = true;
  isExecutable = true;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    array async base base16-bytestring binary bytestring Cabal
    cabal-install-solver Cabal-syntax containers cryptohash-sha256
    directory echo edit-distance exceptions filepath hackage-security
    hashable HTTP lukko mtl network-uri open-browser parsec pretty
    process random regex-base regex-posix resolv safe-exceptions
    semaphore-compat stm tar text time unix zlib
  ];
  executableHaskellDepends = [ base ];
  testHaskellDepends = [
    array base bytestring Cabal Cabal-described cabal-install-solver
    Cabal-QuickCheck Cabal-syntax Cabal-tests Cabal-tree-diff
    containers directory filepath hashable mtl network-uri pretty-show
    QuickCheck random tagged tar tasty tasty-expected-failure
    tasty-golden tasty-hunit tasty-quickcheck time tree-diff zlib
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  postInstall = ''
    mkdir -p $out/share/bash-completion
    mv bash-completion $out/share/bash-completion/completions
  '';
  homepage = "http://www.haskell.org/cabal/";
  description = "The command-line interface for Cabal and Hackage";
  license = lib.licenses.bsd3;
  broken = false;
}