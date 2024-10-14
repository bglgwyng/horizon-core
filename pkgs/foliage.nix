{ mkDerivation, Cabal, Cabal-syntax, aeson, base, base16, binary
, bytestring, cabal-install, containers, cryptohash-sha256
, directory, ed25519, fetchgit, filepath, hackage-security, lib
, network, network-uri, optparse-applicative, process, shake
, stache, tar, tasty, tasty-hunit, text, time, time-compat, tomland
, unix, vector, with-utf8, zlib
}:
mkDerivation {
  pname = "foliage";
  version = "0.6.0.0";
  src = fetchgit {
    url = "https://github.com/input-output-hk/foliage";
    sha256 = "0nphgwz0rqdabjlp1wxbri0vy1li245s1fhadj0fqbv6j6w3kgl8";
    rev = "be9e351036ea105e67330c8969af085981d85f22";
    fetchSubmodules = true;
  };
  isLibrary = false;
  isExecutable = true;
  enableSeparateDataOutput = false;
  executableHaskellDepends = [
    aeson base base16 binary bytestring Cabal cabal-install
    Cabal-syntax containers cryptohash-sha256 directory ed25519
    filepath hackage-security network-uri optparse-applicative shake
    stache tar text time time-compat tomland vector with-utf8 zlib
  ];
  testHaskellDepends = [
    base bytestring containers directory filepath network process tar
    tasty tasty-hunit unix
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  license = lib.licenses.mit;
  broken = false;
}