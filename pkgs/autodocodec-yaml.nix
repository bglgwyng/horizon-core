{ mkDerivation
, autodocodec
, autodocodec-schema
, base
, bytestring
, containers
, fetchgit
, lib
, path
, path-io
, safe-coloured-text
, scientific
, text
, unordered-containers
, vector
, yaml
}:
mkDerivation {
  pname = "autodocodec-yaml";
  version = "0.2.0.3";
  src = fetchgit {
    url = "https://github.com/NorfairKing/autodocodec";
    sha256 = "1b6sx3v5gx9r15d2a2v4fbx2cgdyw1kwbkg9mj7nk211zhzb2kyl";
    rev = "8821ffb7003aabe49ecab286650266a1889a3a3e";
    fetchSubmodules = true;
  };
  postUnpack = "sourceRoot+=/autodocodec-yaml/; echo source root reset to $sourceRoot";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    autodocodec
    autodocodec-schema
    base
    bytestring
    containers
    path
    path-io
    safe-coloured-text
    scientific
    text
    unordered-containers
    vector
    yaml
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/NorfairKing/autodocodec#readme";
  description = "Autodocodec interpreters for yaml";
  license = lib.licenses.mit;
  broken = false;
}
