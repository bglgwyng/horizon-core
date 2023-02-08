{ mkDerivation, base, deepseq, ghc-prim, lib, template-haskell }:
mkDerivation {
  pname = "bytestring";
  version = "0.11.3.1";
  sha256 = "50518e1722be212d09df385e0d1054d6e67c3d125b8782413198d50ac52e075a";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [ base deepseq ghc-prim template-haskell ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/haskell/bytestring";
  description = "Fast, compact, strict and lazy byte strings with a list interface";
  license = lib.licenses.bsd3;
  broken = false;
}
