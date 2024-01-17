{ mkDerivation, Cabal-syntax, base, bytestring, cabal2nix
, containers, dhall, directory, distribution-nixpkgs, either
, fetchzip, flag, horizon-spec, language-nix, lens, lib
, optparse-applicative, path, path-dhall-instance, pretty, silently
, sydtest, text, unliftio
}:
mkDerivation {
  pname = "horizon-gen-nix";
  version = "0.11.1";
  src = fetchzip {
    url = "https://packages.horizon-haskell.net/package/horizon-gen-nix-0.11.1.tar.gz";
    sha256 = "1pakrlf4jrgal4054iphl1k6vpj2kddfxwiwfihvi1ccvnvr25xy";
  };
  isLibrary = true;
  isExecutable = true;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    base bytestring Cabal-syntax cabal2nix containers dhall directory
    distribution-nixpkgs either flag horizon-spec language-nix lens
    optparse-applicative path path-dhall-instance pretty silently text
    unliftio
  ];
  executableHaskellDepends = [ base directory path sydtest ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  description = "Generate nix expressions from horizon-spec definitions";
  license = lib.licenses.mit;
  broken = false;
}