{ mkDerivation
, aeson
, base
, deepseq
, exceptions
, filepath
, hashable
, lib
, template-haskell
, text
}:
mkDerivation {
  pname = "path";
  version = "0.9.2";
  sha256 = "0e64d6307fd8a609a16994b457e88b62360a7d5bf9421c8180b6e3de9bd4bd97";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    aeson
    base
    deepseq
    exceptions
    filepath
    hashable
    template-haskell
    text
  ];
  enableLibraryProfiling = false;
  enableExecutableProfiling = false;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  description = "Support for well-typed paths";
  license = lib.licenses.bsd3;
  broken = false;
}
