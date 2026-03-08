{ mkDerivation, Cabal, Cabal-syntax, QuickCheck, aeson, base
, base16-bytestring, base64-bytestring, bytestring, containers
, cryptohash-sha256, directory, ed25519, filepath, ghc-prim, lib
, mtl, network, network-uri, parsec, pretty, tar, tasty
, tasty-hunit, tasty-quickcheck, template-haskell, temporary, text
, time, transformers, unordered-containers, vector, zlib
}:
mkDerivation {
  pname = "hackage-security";
  version = "0.6.3.2";
  sha256 = "bf8f97868ed5219d0a13a90fcbfad819bbeba4ab368c5cb590b57202c98768f9";
  revision = "1";
  editedCabalFile = "0bglycgf2l1dxilprs5s3bc4gznvilqs48kvv7m11y5wzip4g8jx";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    base base16-bytestring base64-bytestring bytestring Cabal
    Cabal-syntax containers cryptohash-sha256 directory ed25519
    filepath ghc-prim mtl network network-uri parsec pretty tar
    template-haskell time transformers zlib
  ];
  testHaskellDepends = [
    aeson base bytestring Cabal Cabal-syntax containers network-uri
    QuickCheck tar tasty tasty-hunit tasty-quickcheck temporary text
    time unordered-containers vector zlib
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/haskell/hackage-security";
  description = "Hackage security library";
  license = lib.licenses.bsd3;
  broken = false;
}