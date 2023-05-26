{ mkDerivation, base, containers, dhall, fetchzip, flag
, flag-dhall-instance, lib, path, path-dhall-instance
, template-haskell, text, th-lift, version-natural
, version-natural-dhall-instance
}:
mkDerivation {
  pname = "horizon-spec";
  version = "0.12.2";
  src = fetchzip {
    url = "https://gitlab.horizon-haskell.net/haskell/horizon-spec/-/archive/0.12.1/horizon-spec-0.12.1.tar.gz";
    sha256 = "0l2jkcg8asi997m76iwx86dsyms1aqcsdwv5642j7vvrq5iy790h";
  };
  postUnpack = "sourceRoot+=/horizon-spec/; echo source root reset to $sourceRoot";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    base containers dhall flag flag-dhall-instance path
    path-dhall-instance template-haskell text th-lift version-natural
    version-natural-dhall-instance
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://horizon-haskell.net";
  description = "Horizon Stable Package Set Type Definitions";
  license = lib.licenses.mit;
  broken = false;
}