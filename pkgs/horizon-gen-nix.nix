{ mkDerivation, Cabal-syntax, base, bytestring, cabal2nix
, containers, dhall, directory, distribution-nixpkgs, either
, fetchzip, flag, horizon-spec, language-nix, lens, lib
, optparse-applicative, path, path-dhall-instance, pretty, silently
, sydtest, text, unliftio
}:
mkDerivation {
  pname = "horizon-gen-nix";
  version = "0.10.4";
  src = fetchzip {
    url = "https://gitlab.horizon-haskell.net/haskell/horizon-gen-nix/-/archive/0.10.4/horizon-gen-nix-0.10.4.tar.gz";
    sha256 = "0rl41ghhjizp5dpmkqsddfpmxjf3nlr2dhx953rfpl0xfvqx6y0r";
  };
  postUnpack = "sourceRoot+=/horizon-gen-nix/; echo source root reset to $sourceRoot";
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
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  description = "Generate nix expressions from horizon-spec definitions";
  license = lib.licenses.mit;
  broken = false;
}