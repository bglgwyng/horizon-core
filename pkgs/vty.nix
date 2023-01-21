{ mkDerivation
, ansi-terminal
, base
, binary
, blaze-builder
, bytestring
, containers
, deepseq
, directory
, fetchgit
, filepath
, lib
, microlens
, microlens-mtl
, microlens-th
, mtl
, parsec
, stm
, terminfo
, text
, transformers
, unix
, utf8-string
, vector
}:
mkDerivation {
  pname = "vty";
  version = "5.37";
  src = fetchgit {
    url = "https://github.com/locallycompact/vty";
    sha256 = "1xy8vmakxlzlc59zs2jrf2jbgz9df0sk14p9jsnypaz3yziw1afv";
    rev = "aab852a27e4f581d6f32d62e9920792573358d80";
    fetchSubmodules = true;
  };
  isLibrary = true;
  isExecutable = true;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    ansi-terminal
    base
    binary
    blaze-builder
    bytestring
    containers
    deepseq
    directory
    filepath
    microlens
    microlens-mtl
    microlens-th
    mtl
    parsec
    stm
    terminfo
    text
    transformers
    unix
    utf8-string
    vector
  ];
  executableHaskellDepends = [
    base
    containers
    directory
    filepath
    microlens
    microlens-mtl
    mtl
  ];
  enableLibraryProfiling = false;
  enableExecutableProfiling = false;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/jtdaugherty/vty";
  description = "A simple terminal UI library";
  license = lib.licenses.bsd3;
  broken = false;
}
