{ mkDerivation
, ansi-wl-pprint
, async
, base
, bytestring
, clock
, containers
, directory
, doctest
, exceptions
, fetchgit
, filepath
, foldl
, hostname
, lib
, managed
, optional-args
, optparse-applicative
, process
, stm
, streaming-commons
, tasty
, tasty-bench
, tasty-hunit
, temporary
, text
, time
, transformers
, unix
, unix-compat
}:
mkDerivation {
  pname = "turtle";
  version = "1.6.1";
  src = fetchgit {
    url = "https://github.com/locallycompact/turtle";
    sha256 = "11fndkkfhizqajm3nl0h5wl55rhvxk4kvdwnmxbp01i69sns2aka";
    rev = "9d3e12d1d235c05bc262ace0f9e68c45f5c0ab13";
    fetchSubmodules = true;
  };
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    ansi-wl-pprint
    async
    base
    bytestring
    clock
    containers
    directory
    exceptions
    filepath
    foldl
    hostname
    managed
    optional-args
    optparse-applicative
    process
    stm
    streaming-commons
    temporary
    text
    time
    transformers
    unix
    unix-compat
  ];
  testHaskellDepends = [
    base
    doctest
    filepath
    tasty
    tasty-hunit
    temporary
  ];
  benchmarkHaskellDepends = [ base tasty-bench text ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  description = "Shell programming, Haskell-style";
  license = lib.licenses.bsd3;
  broken = false;
}
