{ mkDerivation, HUnit, base, lib, template-haskell, text }:
mkDerivation {
  pname = "string-qq";
  version = "0.0.6";
  sha256 = "43e855b7351d40cca1236583587bb82fd29b3335a0860701f5c53f376ee76492";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [ base template-haskell ];
  testHaskellDepends = [ base HUnit text ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  description = "QuasiQuoter for non-interpolated strings, texts and bytestrings";
  license = lib.licenses.publicDomain;
  broken = false;
}