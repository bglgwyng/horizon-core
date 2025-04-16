{ mkDerivation, Diff, Glob, aeson, array, base, base16-bytestring
, binary, bytestring, comonad, constraints-extras, containers
, criterion, crypton, data-default-class, data-fix, deepseq
, dependent-sum, deriving-compat, directory, dlist, exceptions
, extra, fetchgit, filepath, free, gitrev, hashable, hashing
, haskeline, hedgehog, hnix-store-core, hnix-store-nar
, hnix-store-readonly, hnix-store-remote, http-client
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
  version = "0.17.0";
  src = fetchgit {
    url = "https://github.com/sorki/hnix";
    sha256 = "0xkhizwyycrkjydrdca4jy02r6z2hhjzy7v3k6i3cg0mqaf078nj";
    rev = "155163453cd8165f93df87f617a0661e5df0d0e0";
    fetchSubmodules = true;
  };
  isLibrary = true;
  isExecutable = true;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    aeson array base base16-bytestring binary bytestring comonad
    constraints-extras containers crypton data-default-class data-fix
    deepseq dependent-sum deriving-compat directory dlist exceptions
    extra filepath free gitrev hashable hashing hnix-store-core
    hnix-store-nar hnix-store-readonly hnix-store-remote http-client
    http-client-tls http-types lens-family lens-family-core
    lens-family-th logict megaparsec monad-control monadlist mtl
    neat-interpolation optparse-applicative parser-combinators
    pretty-show prettyprinter process ref-tf regex-tdfa relude
    scientific semialign serialise some split syb template-haskell text
    th-lift-instances these time transformers transformers-base
    unix-compat unordered-containers vector xml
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