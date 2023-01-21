{ mkDerivation
, base
, base-orphans
, comonad
, containers
, lib
, tagged
, template-haskell
, th-abstraction
, transformers
}:
mkDerivation {
  pname = "bifunctors";
  version = "5.5.14";
  sha256 = "530116d0c47cde3b76c3b9b7d11f0599196739033f973317e876776334699264";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    base
    base-orphans
    comonad
    containers
    tagged
    template-haskell
    th-abstraction
    transformers
  ];
  enableLibraryProfiling = false;
  enableExecutableProfiling = false;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "http://github.com/ekmett/bifunctors/";
  description = "Bifunctors";
  license = lib.licenses.bsd3;
  broken = false;
}
