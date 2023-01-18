{ mkDerivation
, aeson
, base
, bytestring
, containers
, fetchgit
, hashable
, lib
, mtl
, scientific
, text
, time
, unordered-containers
, validity
, validity-scientific
, vector
}:
mkDerivation {
  pname = "autodocodec";
  version = "0.2.0.1";
  src = fetchgit {
    url = "https://github.com/NorfairKing/autodocodec";
    sha256 = "1b6sx3v5gx9r15d2a2v4fbx2cgdyw1kwbkg9mj7nk211zhzb2kyl";
    rev = "8821ffb7003aabe49ecab286650266a1889a3a3e";
    fetchSubmodules = true;
  };
  postUnpack = "sourceRoot+=/autodocodec/; echo source root reset to $sourceRoot";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    aeson
    base
    bytestring
    containers
    hashable
    mtl
    scientific
    text
    time
    unordered-containers
    validity
    validity-scientific
    vector
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/NorfairKing/autodocodec#readme";
  description = "Self-documenting encoder and decoder";
  license = lib.licenses.mit;
  broken = false;
}
