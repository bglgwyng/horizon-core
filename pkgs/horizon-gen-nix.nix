{ mkDerivation, Cabal-syntax, base, bytestring, cabal2nix
, containers, dhall, directory, distribution-nixpkgs, either
, fetchzip, flag, horizon-spec, language-nix, lens, lib
, optparse-applicative, path, path-dhall-instance, pretty, silently
, sydtest, text, unliftio
}:
mkDerivation {
  pname = "horizon-gen-nix";
  version = "0.12.0";
  src = fetchzip {
    url = "https://packages.horizon-haskell.net/package/horizon-gen-nix-0.12.0.tar.gz";
    sha256 = "089i0vskgapywh678sxbg0q59zr457nwrsabq66xlrq3kh7wzf7l";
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