{ mkDerivation, base, base-compat, base-orphans, containers, lib
, vector
}:
mkDerivation {
  pname = "topograph";
  version = "1.0.0.2";
  sha256 = "d19e45680a8b6938e91f641096ddb6c879473f025af3688f532f90619ce2d721";
  revision = "1";
  editedCabalFile = "1myk9hz5nrq2xy8mnw0qr93iqjf9bzdbhpqy5d5288bdba6yqhhv";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    base base-compat base-orphans containers vector
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/phadej/topograph";
  description = "Directed acyclic graphs";
  license = lib.licenses.bsd3;
  broken = false;
}