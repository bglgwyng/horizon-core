{ mkDerivation, QuickCheck, aeson, attoparsec, base, bytestring
, clock, containers, criterion, derp, fetchgit, fin, lib, parsec
, quickcheck-instances, tasty, tasty-quickcheck, transformers, vec
}:
mkDerivation {
  pname = "rere";
  version = "0.2";
  src = fetchgit {
    url = "https://github.com/locallycompact/rere";
    sha256 = "1hdrf9ray39aiijdw3qq4g8lqzldgaivy5kji6bphfpahyy2b4wa";
    rev = "f62a29b9ca960877cf594f112be3955011824cc9";
    fetchSubmodules = true;
  };
  revision = "2";
  editedCabalFile = "0kis9dsxr6j36iyq5x85282iingdg0j053llc9vxqz0imfl8rpsb";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    base containers fin parsec QuickCheck transformers vec
  ];
  testHaskellDepends = [
    base containers QuickCheck quickcheck-instances tasty
    tasty-quickcheck
  ];
  benchmarkHaskellDepends = [
    aeson attoparsec base bytestring clock containers criterion derp
    fin parsec vec
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  description = "Regular-expressions extended with fixpoints for context-free powers";
  license = lib.licenses.bsd3;
  broken = false;
}