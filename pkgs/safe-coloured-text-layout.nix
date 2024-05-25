{ mkDerivation, base, bytestring, lib, safe-coloured-text, sydtest
, sydtest-discover, text, validity
}:
mkDerivation {
  pname = "safe-coloured-text-layout";
  version = "0.1.0.0";
  sha256 = "2c57f34d6b23f8611512bbd3508b27d5251300bb89369b1b2d2b2867602326b5";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [ base safe-coloured-text text validity ];
  testHaskellDepends = [
    base bytestring safe-coloured-text sydtest text
  ];
  testToolDepends = [ sydtest-discover ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/NorfairKing/safe-coloured-text#readme";
  description = "Safely layout output coloured text";
  license = lib.licenses.mit;
  broken = false;
}