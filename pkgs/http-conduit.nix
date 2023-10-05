{ mkDerivation, HUnit, aeson, attoparsec, attoparsec-aeson, base
, blaze-builder, bytestring, case-insensitive, conduit
, conduit-extra, cookie, crypton-connection, data-default-class
, hspec, http-client, http-client-tls, http-types, lib, mtl
, network, resourcet, streaming-commons, temporary, text, time, tls
, transformers, unliftio, unliftio-core, utf8-string, wai
, wai-conduit, warp, warp-tls
}:
mkDerivation {
  pname = "http-conduit";
  version = "2.3.8.3";
  sha256 = "6a5109528a2d2a795bac6a7de9486436a7f09d2d3b8949af11b5372bd9ddd7f4";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    aeson attoparsec attoparsec-aeson base bytestring conduit
    conduit-extra http-client http-client-tls http-types mtl resourcet
    transformers unliftio-core
  ];
  testHaskellDepends = [
    aeson attoparsec-aeson base blaze-builder bytestring
    case-insensitive conduit conduit-extra cookie crypton-connection
    data-default-class hspec http-client http-types HUnit network
    resourcet streaming-commons temporary text time tls transformers
    unliftio utf8-string wai wai-conduit warp warp-tls
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/snoyberg/http-client";
  description = "HTTP client package with conduit interface and HTTPS support";
  license = lib.licenses.bsd3;
  broken = false;
}