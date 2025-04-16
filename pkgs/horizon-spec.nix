{ mkDerivation, base, containers, dhall, either, fetchzip, flag
, flag-dhall-instance, lib, path, path-dhall-instance
, template-haskell, text, th-lift, version-natural
, version-natural-dhall-instance
}:
mkDerivation {
  pname = "horizon-spec";
  version = "0.12.4";
  src = fetchzip {
    url = "https://packages.horizon-haskell.net/package/horizon-spec-0.12.4.tar.gz";
    sha256 = "1n3ppmvs7768xlb5l7xmdxb5fhd8f0nfggbjcmpblpvxwx4wlcjz";
  };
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
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://horizon-haskell.net";
  description = "Horizon Stable Package Set Type Definitions";
  license = lib.licenses.mit;
  broken = false;
}