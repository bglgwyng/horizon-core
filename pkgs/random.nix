{ mkDerivation, base, bytestring, deepseq, lib, mtl, splitmix }:
mkDerivation {
  pname = "random";
  version = "1.2.1.1";
  sha256 = "3e1272f7ed6a4d7bd1712b90143ec326fee9b225789222379fea20a9c90c9b76";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [ base bytestring deepseq mtl splitmix ];
  enableLibraryProfiling = false;
  enableExecutableProfiling = false;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  description = "Pseudo-random number generation";
  license = lib.licenses.bsd3;
  broken = false;
}
