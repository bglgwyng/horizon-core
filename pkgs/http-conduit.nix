{ mkDerivation
, aeson
, attoparsec
, base
, bytestring
, conduit
, conduit-extra
, http-client
, http-client-tls
, http-types
, lib
, mtl
, resourcet
, transformers
, unliftio-core
}:
mkDerivation {
  pname = "http-conduit";
  version = "2.3.8";
  sha256 = "cfbef293856fdcce58618726ff911ca28e2ad07c8522b2cd1cfa2cb6e02542ae";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    aeson
    attoparsec
    base
    bytestring
    conduit
    conduit-extra
    http-client
    http-client-tls
    http-types
    mtl
    resourcet
    transformers
    unliftio-core
  ];
  enableLibraryProfiling = false;
  enableExecutableProfiling = false;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "http://www.yesodweb.com/book/http-conduit";
  description = "HTTP client package with conduit interface and HTTPS support";
  license = lib.licenses.bsd3;
  broken = false;
}
