{ mkDerivation, base, containers, exceptions, haskeline, lib, mtl
, process
}:
mkDerivation {
  pname = "repline";
  version = "0.4.2.0";
  sha256 = "6181b3f106b4059eb1c86c4a442083c29335a1d9a3e7cfffecb962ec05b08d5a";
  revision = "1";
  editedCabalFile = "138kdjsw115jvvwplkgw441jzm4pp4x0hyp0kfban31r8j8zxrra";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    base containers exceptions haskeline mtl process
  ];
  testHaskellDepends = [ base containers mtl process ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/sdiehl/repline";
  description = "Haskeline wrapper for GHCi-like REPL interfaces";
  license = lib.licenses.mit;
  broken = false;
}