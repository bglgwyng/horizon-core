{ mkDerivation
, aeson
, autodocodec
, base
, containers
, fetchgit
, lib
, mtl
, text
, unordered-containers
, validity
, validity-aeson
, validity-containers
, validity-text
}:
mkDerivation {
  pname = "autodocodec-schema";
  version = "0.1.0.2";
  src = fetchgit {
    url = "https://github.com/NorfairKing/autodocodec";
    sha256 = "1b6sx3v5gx9r15d2a2v4fbx2cgdyw1kwbkg9mj7nk211zhzb2kyl";
    rev = "8821ffb7003aabe49ecab286650266a1889a3a3e";
    fetchSubmodules = true;
  };
  postUnpack = "sourceRoot+=/autodocodec-schema/; echo source root reset to $sourceRoot";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    aeson
    autodocodec
    base
    containers
    mtl
    text
    unordered-containers
    validity
    validity-aeson
    validity-containers
    validity-text
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/NorfairKing/autodocodec#readme";
  description = "Autodocodec interpreters for JSON Schema";
  license = lib.licenses.mit;
  broken = false;
}
