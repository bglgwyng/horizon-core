{ mkDerivation, base, bytestring, containers, dhall, fetchzip, flag
, horizon-spec, lib, path, text
}:
mkDerivation {
  pname = "horizon-spec-pretty";
  version = "0.1.0";
  src = fetchzip {
    url = "https://gitlab.horizon-haskell.net/haskell/horizon-spec-pretty/-/archive/0.1.2/horizon-spec-pretty-0.1.2.tar.gz";
    sha256 = "1dc6qxj0hkk8fs9ygi86p44x43pngxj1wz5fsxfh1k14n8v39b90";
  };
  postUnpack = "sourceRoot+=/horizon-spec-pretty/; echo source root reset to $sourceRoot";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    base bytestring containers dhall flag horizon-spec path text
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://horizon-haskell.net";
  description = "Horizon Stable Package Set Pretty Printer";
  license = lib.licenses.mit;
  broken = false;
}