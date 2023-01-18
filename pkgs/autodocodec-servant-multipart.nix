{ mkDerivation
, aeson
, autodocodec
, base
, bytestring
, fetchgit
, lib
, servant-multipart
, servant-multipart-api
, text
, unordered-containers
, vector
}:
mkDerivation {
  pname = "autodocodec-servant-multipart";
  version = "0.0.0.0";
  src = fetchgit {
    url = "https://github.com/NorfairKing/autodocodec";
    sha256 = "1b6sx3v5gx9r15d2a2v4fbx2cgdyw1kwbkg9mj7nk211zhzb2kyl";
    rev = "8821ffb7003aabe49ecab286650266a1889a3a3e";
    fetchSubmodules = true;
  };
  postUnpack = "sourceRoot+=/autodocodec-servant-multipart/; echo source root reset to $sourceRoot";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    aeson
    autodocodec
    base
    bytestring
    servant-multipart
    servant-multipart-api
    text
    unordered-containers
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
  description = "Autodocodec interpreters for Servant Multipart";
  license = lib.licenses.mit;
  broken = false;
}
