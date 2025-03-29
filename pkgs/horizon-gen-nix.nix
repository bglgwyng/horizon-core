{ mkDerivation, Cabal-syntax, base, bytestring, cabal2nix
, containers, dhall, directory, distribution-nixpkgs, either
, fetchzip, flag, horizon-spec, language-nix, lens, lib
, optparse-applicative, path, path-dhall-instance, path-io, pretty
, rio, sydtest, text, unliftio
}:
mkDerivation {
  pname = "horizon-gen-nix";
  version = "0.14.0";
  src = fetchzip {
    url = "https://packages.horizon-haskell.net/package/horizon-gen-nix-0.14.0.tar.gz";
    sha256 = "0ah61wcqjj37ya8fkv8fzi0wsr2nlnnpkawqnac0fblnay23ah2w";
  };
  isLibrary = true;
  isExecutable = true;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    base bytestring Cabal-syntax cabal2nix containers dhall directory
    distribution-nixpkgs either flag horizon-spec language-nix lens
    optparse-applicative path path-dhall-instance path-io pretty rio
    text unliftio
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