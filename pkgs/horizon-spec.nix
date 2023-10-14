{ mkDerivation, base, containers, dhall, either, fetchzip, flag
, flag-dhall-instance, lib, path, path-dhall-instance
, template-haskell, text, th-lift, version-natural
, version-natural-dhall-instance
}:
mkDerivation {
  pname = "horizon-spec";
  version = "0.12.4";
  src = fetchzip {
    url = "https://gitlab.horizon-haskell.net/haskell/horizon-spec/-/archive/0.12.4/horizon-spec-0.12.4.tar.gz";
    sha256 = "16gbkrka69izxfsjxhdwp3nj5jpz3bwzf404k6icmdp0xlpxhpfx";
  };
  postUnpack = "sourceRoot+=/horizon-spec/; echo source root reset to $sourceRoot";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    base containers dhall either flag flag-dhall-instance path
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