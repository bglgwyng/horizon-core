{ mkDerivation, QuickCheck, aeson, aeson-pretty, base, base-orphans
, base16-bytestring, base64-bytestring, bytestring, cborg
, criterion, deepseq, directory, lib, process, scientific, tasty
, tasty-hunit, text, unordered-containers, vector, zlib
}:
mkDerivation {
  pname = "cborg-json";
  version = "0.2.6.0";
  sha256 = "db0b7140ca041ac50652c0a6859eb01cdaabbcdf81fbf601d3b45ecf6b6cdddc";
  revision = "2";
  editedCabalFile = "1vj7p8k3ksb6fizsl39rb99zsjfh1wm7i9q9m18s4c8llnylhw0a";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    aeson aeson-pretty base base64-bytestring cborg scientific text
    unordered-containers vector
  ];
  testHaskellDepends = [
    aeson base base-orphans base16-bytestring bytestring cborg
    QuickCheck tasty tasty-hunit text
  ];
  benchmarkHaskellDepends = [
    aeson base bytestring cborg criterion deepseq directory process
    zlib
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/well-typed/cborg";
  description = "A library for encoding JSON as CBOR";
  license = lib.licenses.bsd3;
  broken = false;
}