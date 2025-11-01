{ mkDerivation, HTTP, base, lib }:
mkDerivation {
  pname = "js-jquery";
  version = "3.7.1";
  sha256 = "a087fa01a1c52f5386d43f5355f64841c5a4b56b53720090d66b5aa00bfeb106";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = true;
  libraryHaskellDepends = [ base ];
  testHaskellDepends = [ base HTTP ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/ndmitchell/js-jquery#readme";
  description = "Obtain minified jQuery code";
  license = lib.licenses.mit;
  broken = false;
}