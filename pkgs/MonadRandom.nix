{ mkDerivation
, base
, lib
, mtl
, primitive
, random
, transformers
, transformers-compat
}:
mkDerivation {
  pname = "MonadRandom";
  version = "0.6";
  sha256 = "c9388630895c3e68035ab804004de852b63a95d083aa140dc0e1481c854ed044";
  revision = "2";
  editedCabalFile = "0pkfprfr4386s2a67dk0kazn2x3m2nfr3w5r32y75rb2aa25dbmy";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    base
    mtl
    primitive
    random
    transformers
    transformers-compat
  ];
  enableLibraryProfiling = false;
  enableExecutableProfiling = false;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  description = "Random-number generation monad";
  license = lib.licenses.bsd3;
  broken = false;
}
