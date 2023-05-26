{ mkDerivation, base, fetchzip, horizon-spec, lens, lib }:
mkDerivation {
  pname = "horizon-spec-lens";
  version = "0.2.2";
  src = fetchzip {
    url = "https://gitlab.horizon-haskell.net/haskell/horizon-spec-lens/-/archive/0.2.2/horizon-spec-lens-0.2.2.tar.gz";
    sha256 = "1614b3i0fv86ia6i1i87gipy3f762q328ym8j808n1f0cb2i6k6f";
  };
  postUnpack = "sourceRoot+=/horizon-spec-lens/; echo source root reset to $sourceRoot";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [ base horizon-spec lens ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://horizon-haskell.net";
  description = "Horizon Stable Package Set Lenses";
  license = lib.licenses.mit;
  broken = false;
}