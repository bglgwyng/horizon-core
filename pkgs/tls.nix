{ mkDerivation
, asn1-encoding
, asn1-types
, async
, base
, bytestring
, cereal
, cryptonite
, data-default-class
, hourglass
, lib
, memory
, mtl
, network
, transformers
, x509
, x509-store
, x509-validation
}:
mkDerivation {
  pname = "tls";
  version = "1.6.0";
  sha256 = "d29d20afc1c1b852a3c39b076ec853cb596ac888cf521e54144441dec689e498";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    asn1-encoding
    asn1-types
    async
    base
    bytestring
    cereal
    cryptonite
    data-default-class
    hourglass
    memory
    mtl
    network
    transformers
    x509
    x509-store
    x509-validation
  ];
  enableLibraryProfiling = false;
  enableExecutableProfiling = false;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "http://github.com/vincenthz/hs-tls";
  description = "TLS/SSL protocol native implementation (Server and Client)";
  license = lib.licenses.bsd3;
  broken = false;
}
