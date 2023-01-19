{ mkDerivation
, QuickCheck
, base
, bimap
, bytestring
, config-ini
, containers
, contravariant
, data-clist
, deepseq
, directory
, exceptions
, fetchgit
, filepath
, lib
, microlens
, microlens-mtl
, microlens-th
, mtl
, stm
, template-haskell
, text
, text-zipper
, unix
, vector
, vty
, word-wrap
}:
mkDerivation {
  pname = "brick";
  version = "1.5";
  src = fetchgit {
    url = "https://github.com/locallycompact/brick";
    sha256 = "1za7bsmnxrl75rymjgf62y2rfdpz0w4r0n1gnn2dwvsy2x3ngawb";
    rev = "0c0988f62e5e2ad6a3b3bd5ca005ec7d281c12a7";
    fetchSubmodules = true;
  };
  isLibrary = true;
  isExecutable = true;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    base
    bimap
    bytestring
    config-ini
    containers
    contravariant
    data-clist
    deepseq
    directory
    exceptions
    filepath
    microlens
    microlens-mtl
    microlens-th
    mtl
    stm
    template-haskell
    text
    text-zipper
    unix
    vector
    vty
    word-wrap
  ];
  testHaskellDepends = [
    base
    containers
    microlens
    QuickCheck
    vector
    vty
  ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/jtdaugherty/brick/";
  description = "A declarative terminal user interface library";
  license = lib.licenses.bsd3;
  broken = false;
}
