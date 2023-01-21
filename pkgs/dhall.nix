{ mkDerivation
, Diff
, aeson
, aeson-pretty
, ansi-terminal
, atomic-write
, base
, base16-bytestring
, bytestring
, case-insensitive
, cborg
, cborg-json
, containers
, contravariant
, cryptohash-sha256
, data-fix
, deepseq
, directory
, dotgen
, either
, exceptions
, filepath
, half
, hashable
, haskeline
, http-client
, http-client-tls
, http-types
, indexed-traversable
, lens-family-core
, lib
, megaparsec
, mmorph
, mtl
, network-uri
, optparse-applicative
, parser-combinators
, parsers
, pretty-simple
, prettyprinter
, prettyprinter-ansi-terminal
, profunctors
, repline
, scientific
, serialise
, template-haskell
, text
, text-manipulate
, text-short
, th-lift-instances
, time
, transformers
, unordered-containers
, uri-encode
, vector
}:
mkDerivation {
  pname = "dhall";
  version = "1.41.2";
  sha256 = "6a9a026e698e5c1a1e103fcb376e8494615b03ef2450f0b6c5e6b43877cea592";
  revision = "4";
  editedCabalFile = "0innb3cn98ynb8bd83jdyrm64ij7wcvajg5qcwzdwbyzpr62anfx";
  isLibrary = true;
  isExecutable = true;
  enableSeparateDataOutput = true;
  libraryHaskellDepends = [
    aeson
    aeson-pretty
    ansi-terminal
    atomic-write
    base
    base16-bytestring
    bytestring
    case-insensitive
    cborg
    cborg-json
    containers
    contravariant
    cryptohash-sha256
    data-fix
    deepseq
    Diff
    directory
    dotgen
    either
    exceptions
    filepath
    half
    hashable
    haskeline
    http-client
    http-client-tls
    http-types
    indexed-traversable
    lens-family-core
    megaparsec
    mmorph
    mtl
    network-uri
    optparse-applicative
    parser-combinators
    parsers
    pretty-simple
    prettyprinter
    prettyprinter-ansi-terminal
    profunctors
    repline
    scientific
    serialise
    template-haskell
    text
    text-manipulate
    text-short
    th-lift-instances
    time
    transformers
    unordered-containers
    uri-encode
    vector
  ];
  executableHaskellDepends = [
    aeson
    aeson-pretty
    ansi-terminal
    atomic-write
    base
    base16-bytestring
    bytestring
    case-insensitive
    cborg
    cborg-json
    containers
    contravariant
    data-fix
    deepseq
    Diff
    directory
    dotgen
    either
    exceptions
    filepath
    half
    hashable
    haskeline
    indexed-traversable
    lens-family-core
    megaparsec
    mmorph
    mtl
    network-uri
    optparse-applicative
    parser-combinators
    parsers
    pretty-simple
    prettyprinter
    prettyprinter-ansi-terminal
    profunctors
    repline
    scientific
    serialise
    template-haskell
    text
    text-manipulate
    text-short
    th-lift-instances
    time
    transformers
    unordered-containers
    uri-encode
    vector
  ];
  enableLibraryProfiling = false;
  enableExecutableProfiling = false;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  description = "A configuration language guaranteed to terminate";
  license = lib.licenses.bsd3;
  broken = false;
}
