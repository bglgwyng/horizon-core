{ mkDerivation, array, async, base, base-orphans, base64-bytestring
, bifunctors, bytestring, cereal, cereal-vector, clock, containers
, contravariant, criterion, cryptohash-sha1, deepseq, directory
, fetchgit, filepath, free, ghc-prim, hashable, hspec
, hspec-discover, hspec-smallcheck, integer-gmp, lib, lifted-base
, monad-control, mono-traversable, nats, network, primitive
, resourcet, safe, smallcheck, store-core, syb, template-haskell
, text, th-lift, th-lift-instances, th-orphans, th-reify-many
, th-utilities, time, transformers, unordered-containers, vector
, vector-binary-instances, void, weigh
}:
mkDerivation {
  pname = "store";
  version = "0.7.19";
  src = fetchgit {
    url = "https://github.com/jcmartin/store";
    sha256 = "1mddyzphgwwsm15gkrxyfxn5zkpfalkbh49sbh6g88v1wp9ap95i";
    rev = "1bf59ea022cb8a526b8782a431040ee55476c513";
    fetchSubmodules = true;
  };
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    array async base base-orphans base64-bytestring bifunctors
    bytestring containers contravariant cryptohash-sha1 deepseq
    directory filepath free ghc-prim hashable hspec hspec-smallcheck
    integer-gmp lifted-base monad-control mono-traversable nats network
    primitive resourcet safe smallcheck store-core syb template-haskell
    text th-lift th-lift-instances th-orphans th-reify-many
    th-utilities time transformers unordered-containers vector void
  ];
  testHaskellDepends = [
    array async base base-orphans base64-bytestring bifunctors
    bytestring clock containers contravariant cryptohash-sha1 deepseq
    directory filepath free ghc-prim hashable hspec hspec-smallcheck
    integer-gmp lifted-base monad-control mono-traversable nats network
    primitive resourcet safe smallcheck store-core syb template-haskell
    text th-lift th-lift-instances th-orphans th-reify-many
    th-utilities time transformers unordered-containers vector void
  ];
  testToolDepends = [ hspec-discover ];
  benchmarkHaskellDepends = [
    array async base base-orphans base64-bytestring bifunctors
    bytestring cereal cereal-vector containers contravariant criterion
    cryptohash-sha1 deepseq directory filepath free ghc-prim hashable
    hspec hspec-smallcheck integer-gmp lifted-base monad-control
    mono-traversable nats network primitive resourcet safe smallcheck
    store-core syb template-haskell text th-lift th-lift-instances
    th-orphans th-reify-many th-utilities time transformers
    unordered-containers vector vector-binary-instances void weigh
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/mgsloan/store#readme";
  description = "Fast binary serialization";
  license = lib.licenses.mit;
  broken = false;
}