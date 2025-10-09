{ mkDerivation, Diff, OneTuple, QuickCheck, base, base-compat
, base-orphans, base16-bytestring, bytestring, character-ps
, containers, data-fix, deepseq, directory, dlist, exceptions
, filepath, generic-deriving, generically, ghc-prim, hashable
, indexed-traversable, integer-conversion, integer-logarithms, lib
, network-uri, nothunks, primitive, quickcheck-instances
, scientific, semialign, strict, tagged, tasty, tasty-golden
, tasty-hunit, tasty-quickcheck, template-haskell, text
, text-iso8601, text-short, th-abstraction, these, time
, time-compat, unordered-containers, uuid-types, vector, witherable
}:
mkDerivation {
  pname = "aeson";
  version = "2.2.3.0";
  sha256 = "daa25cf428256ad05d21f2bfa44077c1b14d6c784b7930a202ee901f11cc6baa";
  revision = "4";
  editedCabalFile = "0yw5kahz82kls4svn0qssckvx143k73h5nqg0z1d4s7ibqww4j3x";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    base bytestring character-ps containers data-fix deepseq dlist
    exceptions generically ghc-prim hashable indexed-traversable
    integer-conversion integer-logarithms network-uri OneTuple
    primitive QuickCheck scientific semialign strict tagged
    template-haskell text text-iso8601 text-short th-abstraction these
    time time-compat unordered-containers uuid-types vector witherable
  ];
  testHaskellDepends = [
    base base-compat base-orphans base16-bytestring bytestring
    containers data-fix deepseq Diff directory dlist filepath
    generic-deriving generically ghc-prim hashable indexed-traversable
    integer-logarithms network-uri nothunks OneTuple primitive
    QuickCheck quickcheck-instances scientific strict tagged tasty
    tasty-golden tasty-hunit tasty-quickcheck template-haskell text
    text-short these time time-compat unordered-containers uuid-types
    vector
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/haskell/aeson";
  description = "Fast JSON parsing and encoding";
  license = lib.licenses.bsd3;
  broken = false;
}