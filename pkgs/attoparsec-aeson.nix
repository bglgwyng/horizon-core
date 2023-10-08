{ mkDerivation, aeson, attoparsec, base, bytestring, fetchgit
, integer-conversion, lib, primitive, scientific, text, vector
}:
mkDerivation {
  pname = "attoparsec-aeson";
  version = "2.2.0.1";
  src = fetchgit {
    url = "https://github.com/haskell/aeson";
    sha256 = "0agmd141dspccvvl0rwwsal5bbpdq5bh77x87lx0gy1p1k6sx7q0";
    rev = "397b9893cab8d298a537abbe49b436af704cebde";
    fetchSubmodules = true;
  };
  postUnpack = "sourceRoot+=/attoparsec-aeson/; echo source root reset to $sourceRoot";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    aeson attoparsec base bytestring integer-conversion primitive
    scientific text vector
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/haskell/aeson";
  description = "Parsing of aeson's Value with attoparsec";
  license = lib.licenses.bsd3;
  broken = false;
}