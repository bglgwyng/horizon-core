{ mkDerivation, autodocodec, autodocodec-yaml, base, bytestring
, conduit, containers, envparse, fetchgit, fsnotify, lib
, optparse-applicative, path, path-io, pretty-show, process
, safe-coloured-text, safe-coloured-text-layout
, safe-coloured-text-terminfo, text, time, typed-process, unix
, unliftio, yaml
}:
mkDerivation {
  pname = "feedback";
  version = "0.1.0.5";
  src = fetchgit {
    url = "https://github.com/NorfairKing/feedback";
    sha256 = "07rbgmqqdwbfp93cgbdkmbr07cz9z3i7spqgxxy390rf4qgn0wyr";
    rev = "71042ec29545b634bce4aadbceea62651dba7f8d";
    fetchSubmodules = true;
  };
  postUnpack = "sourceRoot+=/feedback/; echo source root reset to $sourceRoot";
  isLibrary = true;
  isExecutable = true;
  enableSeparateDataOutput = false;
  libraryHaskellDepends = [
    autodocodec autodocodec-yaml base bytestring conduit containers
    envparse fsnotify optparse-applicative path path-io pretty-show
    process safe-coloured-text safe-coloured-text-layout
    safe-coloured-text-terminfo text time typed-process unix unliftio
    yaml
  ];
  executableHaskellDepends = [ base ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = true;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  hyperlinkSource = false;
  homepage = "https://github.com/NorfairKing/feedback#readme";
  description = "Declarative feedback loop manager";
  license = lib.licenses.gpl3Only;
  broken = false;
}