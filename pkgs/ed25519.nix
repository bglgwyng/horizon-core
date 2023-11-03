{ mkDerivation, QuickCheck, base, bytestring, criterion, deepseq
, directory, doctest, filepath, ghc-prim, hlint, lib
}:
mkDerivation {
  pname = "ed25519";
  version = "0.0.5.0";
  sha256 = "d8a5958ebfa9309790efade64275dc5c441b568645c45ceed1b0c6ff36d6156d";
  revision = "8";
  editedCabalFile = "0x8wx1mp6lf9cgz0p326m76p181r14fyxwwq8iicrx8sha4kff28";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [ base bytestring ghc-prim ];
  testHaskellDepends = [
    base bytestring directory doctest filepath hlint QuickCheck
  ];
  benchmarkHaskellDepends = [ base bytestring criterion deepseq ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/thoughtpolice/hs-ed25519/";
  description = "Ed25519 cryptographic signatures";
  license = lib.licenses.mit;
  broken = false;
}