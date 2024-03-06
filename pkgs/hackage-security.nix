{ mkDerivation, Cabal, Cabal-syntax, QuickCheck, aeson, base
, base16-bytestring, base64-bytestring, bytestring, containers
, cryptohash-sha256, directory, ed25519, filepath, ghc-prim, lib
, lukko, mtl, network, network-uri, parsec, pretty, tar, tasty
, tasty-hunit, tasty-quickcheck, template-haskell, temporary, text
, time, transformers, unordered-containers, vector, zlib
}:
mkDerivation {
  pname = "hackage-security";
  version = "0.6.2.4";
  sha256 = "8b925b3bb04b42e93ae60b4db1df65e263feb5642c7b0e76134e691887ed4c82";
  revision = "1";
  editedCabalFile = "0n3jss7hignrjzgzrk2krq9jffh1bfarmacmjlmigcg5ha91d5cn";
  isLibrary = true;
  isExecutable = false;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    base base16-bytestring base64-bytestring bytestring Cabal
    Cabal-syntax containers cryptohash-sha256 directory ed25519
    filepath ghc-prim lukko mtl network network-uri parsec pretty tar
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