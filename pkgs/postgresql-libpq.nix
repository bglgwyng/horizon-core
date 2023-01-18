{ mkDerivation
, Cabal
, base
, bytestring
, fetchgit
, lib
, postgresql
, unix
}:
mkDerivation {
  pname = "postgresql-libpq";
  version = "0.9.5.0";
  src = fetchgit {
    url = "http://github.com/locallycompact/postgresql-libpq";
    sha256 = "141xb9r8driqfjj33m2p3iji5a96f4qm9z6hqvj4qshi6jal5hqh";
    rev = "91c5308e026a4ebf63c0a204e9a5e6d9c43882da";
    fetchSubmodules = true;
  };
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  setupHaskellDepends = [ base Cabal ];
  libraryHaskellDepends = [ base bytestring unix ];
  librarySystemDepends = [ postgresql ];
  testHaskellDepends = [ base bytestring ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/haskellari/postgresql-libpq";
  description = "low-level binding to libpq";
  license = lib.licenses.bsd3;
  broken = false;
}
