{ mkDerivation, QuickCheck, aeson, base, binary, blaze-html
, blaze-markup, bytestring, cmdargs, conduit, conduit-extra
, containers, crypton-connection, deepseq, directory, extra
, fetchgit, filepath, foundation, hashable, haskell-src-exts
, http-conduit, http-types, js-flot, js-jquery, lib, mmap
, old-locale, process-extras, resourcet, storable-tuple, tar
, template-haskell, text, time, transformers, uniplate, utf8-string
, vector, wai, wai-logger, warp, warp-tls, zlib
}:
mkDerivation {
  pname = "hoogle";
  version = "5.0.18.3";
  src = fetchgit {
    url = "https://github.com/ndmitchell/hoogle";
    sha256 = "0ycdip7grizi12wfkq4m161bi7rxdl441d6dj9y50xhwbbbrkhf5";
    rev = "0be38ee5e078e31ef7eabeaba255aed12ce7055d";
    fetchSubmodules = true;
  };
  isLibrary = true;
  isExecutable = true;
  enableSeparateDataOutput = true;
  libraryHaskellDepends = [
    aeson base binary blaze-html blaze-markup bytestring cmdargs
    conduit conduit-extra containers crypton-connection deepseq
    directory extra filepath foundation hashable haskell-src-exts
    http-conduit http-types js-flot js-jquery mmap old-locale
    process-extras QuickCheck resourcet storable-tuple tar
    template-haskell text time transformers uniplate utf8-string vector
    wai wai-logger warp warp-tls zlib
  ];
  executableHaskellDepends = [ base ];
  enableLibraryProfiling = true;
  enableExecutableProfiling = true;
  doHaddock = false;
  jailbreak = true;
  doCheck = false;
  doBenchmark = false;
  testTarget = "--test-option=--no-net";
  hyperlinkSource = false;
  homepage = "https://hoogle.haskell.org/";
  description = "Haskell API Search";
  license = lib.licenses.bsd3;
  broken = false;
}