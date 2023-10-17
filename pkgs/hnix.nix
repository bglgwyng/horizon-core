{ mkDerivation, Diff, Glob, aeson, array, base, base16-bytestring
, binary, bytestring, comonad, containers, criterion, cryptonite
, data-fix, deepseq, deriving-compat, directory, exceptions, extra
, fetchgit, filepath, free, gitrev, hashable, hashing, haskeline
, hedgehog, hnix-store-core, hnix-store-remote, http-client
, http-client-tls, http-types, lens-family, lens-family-core
, lens-family-th, lib, logict, megaparsec, monad-control, monadlist
, mtl, neat-interpolation, optparse-applicative, parser-combinators
, pretty-show, prettyprinter, process, ref-tf, regex-tdfa, relude
, repline, scientific, semialign, serialise, some, split, syb
, tasty, tasty-hedgehog, tasty-hunit, tasty-th, template-haskell
, text, th-lift-instances, these, time, transformers
, transformers-base, unix-compat, unordered-containers, vector, xml
}:
mkDerivation {
  pname = "hnix";
  version = "0.16.0";
  src = fetchgit {
    url = "https://github.com/haskell-nix/hnix";
    sha256 = "09v37b69wd7d0lqcp4xvs5fkd04danczcq611pfh1m6dbb41bd92";
    rev = "2c7552d115bd51f38a9e2e5bc1642a3712f3b2f7";
    fetchSubmodules = true;
  };
  isLibrary = true;
  isExecutable = true;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    aeson array base base16-bytestring binary bytestring comonad
    containers cryptonite data-fix deepseq deriving-compat directory
    exceptions extra filepath free gitrev hashable hashing
    hnix-store-core hnix-store-remote http-client http-client-tls
    http-types lens-family lens-family-core lens-family-th logict
    megaparsec monad-control monadlist mtl neat-interpolation
    optparse-applicative parser-combinators pretty-show prettyprinter
    process ref-tf regex-tdfa relude scientific semialign serialise
    some split syb template-haskell text th-lift-instances these time
    transformers transformers-base unix-compat unordered-containers
    vector xml
  ];
  executableHaskellDepends = [
    aeson base comonad containers data-fix deepseq exceptions filepath
    free haskeline optparse-applicative pretty-show prettyprinter
    ref-tf relude repline serialise template-haskell time
  ];
  testHaskellDepends = [
    base containers data-fix Diff directory exceptions filepath Glob
    hedgehog megaparsec neat-interpolation optparse-applicative
    pretty-show prettyprinter process relude serialise split tasty
    tasty-hedgehog tasty-hunit tasty-th template-haskell time
    unix-compat
  ];
  benchmarkHaskellDepends = [
    base criterion data-fix exceptions filepath optparse-applicative
    relude serialise template-haskell time
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/haskell-nix/hnix#readme";
  description = "Haskell implementation of the Nix language";
  license = lib.licenses.bsd3;
  broken = false;
}