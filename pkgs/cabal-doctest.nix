{ mkDerivation, Cabal, base, directory, filepath, lib }:
mkDerivation {
  pname = "cabal-doctest";
  version = "1.0.10";
  sha256 = "81cad0fc48615729dcbeec3ecd12bb429757f299acad14b92ef0b957103e94d3";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [ base Cabal directory filepath ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/ulidtko/cabal-doctest";
  description = "A Setup.hs helper for running doctests";
  license = lib.licenses.bsd3;
  broken = false;
}