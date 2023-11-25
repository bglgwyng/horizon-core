{ mkDerivation, base, lib, psqueues, unix-time }:
mkDerivation {
  pname = "network-control";
  version = "0.0.2";
  sha256 = "134e9c6f309641bfbb508d8c3957bca76a2715e71138f4c058dba675b06326d4";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [ base psqueues unix-time ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  description = "Library to control network protocols";
  license = lib.licenses.bsd3;
  broken = false;
}