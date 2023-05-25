{ mkDerivation, Cabal-syntax, base, bytestring, cabal2nix
, containers, dhall, directory, distribution-nixpkgs, either
, fetchzip, horizon-spec, language-nix, lens, lib
, optparse-applicative, path, path-dhall-instance, pretty
, raw-strings-qq, silently, sydtest, text
}:
mkDerivation {
  pname = "horizon-gen-nix";
  version = "0.10.0";
  src = fetchzip {
    url = "https://gitlab.horizon-haskell.net/haskell/horizon-gen-nix/-/archive/0.10.0/horizon-gen-nix-0.10.0.tar.gz";
    sha256 = "17h2k5micnsd76bpcr48zlqqcy8x9gy9yfagya5fmiyj709gmjbk";
  };
  postUnpack = "sourceRoot+=/horizon-gen-nix/; echo source root reset to $sourceRoot";
  isLibrary = true;
  isExecutable = true;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    base bytestring Cabal-syntax cabal2nix containers dhall directory
    distribution-nixpkgs either horizon-spec language-nix lens
    optparse-applicative path path-dhall-instance pretty raw-strings-qq
    silently text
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