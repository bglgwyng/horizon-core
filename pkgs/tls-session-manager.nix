{ mkDerivation, auto-update, base, basement, bytestring, clock
, crypto-token, lib, memory, psqueues, serialise, tls
}:
mkDerivation {
  pname = "tls-session-manager";
  version = "0.0.6";
  sha256 = "5fb140ae7c35c2f82122083ba545ab129eea19889a706b5cc7b9564b4a432b05";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    auto-update base basement bytestring clock crypto-token memory
    psqueues serialise tls
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  description = "In-memory TLS session DB and session ticket";
  license = lib.licenses.bsd3;
  broken = false;
}