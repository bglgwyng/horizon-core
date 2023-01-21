{ mkDerivation
, Cabal
, Glob
, aeson
, base
, bifunctors
, bytestring
, containers
, cryptonite
, deepseq
, directory
, filepath
, http-client
, http-client-tls
, http-types
, infer-license
, lib
, pretty
, scientific
, text
, transformers
, unordered-containers
, vector
, yaml
}:
mkDerivation {
  pname = "hpack";
  version = "0.35.0";
  sha256 = "c6bdbc2d48dac398d3c35120a11455f507639f275befc4fda0a26662db2231b2";
  revision = "1";
  editedCabalFile = "1x0rmra2fpfzmhhw090iila2drfdmb1y28ybypmgbi0asa1zl751";
  isLibrary = true;
  isExecutable = true;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    aeson
    base
    bifunctors
    bytestring
    Cabal
    containers
    cryptonite
    deepseq
    directory
    filepath
    Glob
    http-client
    http-client-tls
    http-types
    infer-license
    pretty
    scientific
    text
    transformers
    unordered-containers
    vector
    yaml
  ];
  executableHaskellDepends = [
    aeson
    base
    bifunctors
    bytestring
    Cabal
    containers
    cryptonite
    deepseq
    directory
    filepath
    Glob
    http-client
    http-client-tls
    http-types
    infer-license
    pretty
    scientific
    text
    transformers
    unordered-containers
    vector
    yaml
  ];
  enableLibraryProfiling = false;
  enableExecutableProfiling = false;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/sol/hpack#readme";
  description = "A modern format for Haskell packages";
  license = lib.licenses.mit;
  broken = false;
}
