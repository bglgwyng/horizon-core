{ pkgs, lib, callPackage, ... }:

self: with pkgs.haskell.lib; {
  ChasingBottoms = self.callPackage (./pkgs/ChasingBottoms.nix) { };

  Diff = self.callPackage (./pkgs/Diff.nix) { };

  Glob = self.callPackage (./pkgs/Glob.nix) { };

  HTTP = self.callPackage (./pkgs/HTTP.nix) { };

  HUnit = self.callPackage (./pkgs/HUnit.nix) { };

  ListLike = self.callPackage (./pkgs/ListLike.nix) { };

  MonadRandom = self.callPackage (./pkgs/MonadRandom.nix) { };

  OneTuple = self.callPackage (./pkgs/OneTuple.nix) { };

  PSQueue = self.callPackage (./pkgs/PSQueue.nix) { };

  QuickCheck = self.callPackage (./pkgs/QuickCheck.nix) { };

  SHA = self.callPackage (./pkgs/SHA.nix) { };

  StateVar = self.callPackage (./pkgs/StateVar.nix) { };

  abstract-deque = self.callPackage (./pkgs/abstract-deque.nix) { };

  abstract-par = self.callPackage (./pkgs/abstract-par.nix) { };

  adjunctions = self.callPackage (./pkgs/adjunctions.nix) { };

  aeson = self.callPackage (./pkgs/aeson.nix) { };

  aeson-pretty = self.callPackage (./pkgs/aeson-pretty.nix) { };

  algebraic-graphs = self.callPackage (./pkgs/algebraic-graphs.nix) { };

  ansi-terminal = self.callPackage (./pkgs/ansi-terminal.nix) { };

  ansi-terminal-types = self.callPackage (./pkgs/ansi-terminal-types.nix) { };

  ansi-wl-pprint = self.callPackage (./pkgs/ansi-wl-pprint.nix) { };

  appar = self.callPackage (./pkgs/appar.nix) { };

  asn1-encoding = self.callPackage (./pkgs/asn1-encoding.nix) { };

  asn1-parse = self.callPackage (./pkgs/asn1-parse.nix) { };

  asn1-types = self.callPackage (./pkgs/asn1-types.nix) { };

  assoc = self.callPackage (./pkgs/assoc.nix) { };

  async = self.callPackage (./pkgs/async.nix) { };

  atomic-primops = self.callPackage (./pkgs/atomic-primops.nix) { };

  atomic-write = self.callPackage (./pkgs/atomic-write.nix) { };

  attoparsec = self.callPackage (./pkgs/attoparsec.nix) { };

  attoparsec-aeson = self.callPackage (./pkgs/attoparsec-aeson.nix) { };

  attoparsec-iso8601 = self.callPackage (./pkgs/attoparsec-iso8601.nix) { };

  auto-update = self.callPackage (./pkgs/auto-update.nix) { };

  autodocodec = self.callPackage (./pkgs/autodocodec.nix) { };

  autodocodec-schema = self.callPackage (./pkgs/autodocodec-schema.nix) { };

  autodocodec-yaml = self.callPackage (./pkgs/autodocodec-yaml.nix) { };

  barbies = self.callPackage (./pkgs/barbies.nix) { };

  base-compat = self.callPackage (./pkgs/base-compat.nix) { };

  base-compat-batteries = self.callPackage (./pkgs/base-compat-batteries.nix) { };

  base-orphans = self.callPackage (./pkgs/base-orphans.nix) { };

  base16 = self.callPackage (./pkgs/base16.nix) { };

  base16-bytestring = self.callPackage (./pkgs/base16-bytestring.nix) { };

  base64-bytestring = self.callPackage (./pkgs/base64-bytestring.nix) { };

  basement = self.callPackage (./pkgs/basement.nix) { };

  bifunctors = self.callPackage (./pkgs/bifunctors.nix) { };

  bimap = self.callPackage (./pkgs/bimap.nix) { };

  bitvec = self.callPackage (./pkgs/bitvec.nix) { };

  blaze-builder = self.callPackage (./pkgs/blaze-builder.nix) { };

  blaze-html = self.callPackage (./pkgs/blaze-html.nix) { };

  blaze-markup = self.callPackage (./pkgs/blaze-markup.nix) { };

  boring = self.callPackage (./pkgs/boring.nix) { };

  brick = self.callPackage (./pkgs/brick.nix) { };

  bsb-http-chunked = self.callPackage (./pkgs/bsb-http-chunked.nix) { };

  byteable = self.callPackage (./pkgs/byteable.nix) { };

  byteorder = self.callPackage (./pkgs/byteorder.nix) { };

  bytestring-builder = self.callPackage (./pkgs/bytestring-builder.nix) { };

  bytestring-handle = self.callPackage (./pkgs/bytestring-handle.nix) { };

  cabal-doctest = self.callPackage (./pkgs/cabal-doctest.nix) { };

  cabal-install = self.callPackage (./pkgs/cabal-install.nix) { };

  cabal-install-solver = self.callPackage (./pkgs/cabal-install-solver.nix) { };

  cabal-plan = self.callPackage (./pkgs/cabal-plan.nix) { };

  cabal2nix = self.callPackage (./pkgs/cabal2nix.nix) { };

  call-stack = self.callPackage (./pkgs/call-stack.nix) { };

  case-insensitive = self.callPackage (./pkgs/case-insensitive.nix) { };

  cborg = self.callPackage (./pkgs/cborg.nix) { };

  cborg-json = self.callPackage (./pkgs/cborg-json.nix) { };

  cereal = self.callPackage (./pkgs/cereal.nix) { };

  cereal-vector = self.callPackage (./pkgs/cereal-vector.nix) { };

  charset = self.callPackage (./pkgs/charset.nix) { };

  clock = self.callPackage (./pkgs/clock.nix) { };

  cmdargs = self.callPackage (./pkgs/cmdargs.nix) { };

  code-page = self.callPackage (./pkgs/code-page.nix) { };

  colour = self.callPackage (./pkgs/colour.nix) { };

  comonad = self.callPackage (./pkgs/comonad.nix) { };

  concurrent-output = self.callPackage (./pkgs/concurrent-output.nix) { };

  concurrent-split = self.callPackage (./pkgs/concurrent-split.nix) { };

  conduit = self.callPackage (./pkgs/conduit.nix) { };

  conduit-extra = self.callPackage (./pkgs/conduit-extra.nix) { };

  config-ini = self.callPackage (./pkgs/config-ini.nix) { };

  constraints = self.callPackage (./pkgs/constraints.nix) { };

  contravariant = self.callPackage (./pkgs/contravariant.nix) { };

  cookie = self.callPackage (./pkgs/cookie.nix) { };

  criterion-measurement = self.callPackage (./pkgs/criterion-measurement.nix) { };

  crypto-api = self.callPackage (./pkgs/crypto-api.nix) { };

  crypto-api-tests = self.callPackage (./pkgs/crypto-api-tests.nix) { };

  cryptohash = self.callPackage (./pkgs/cryptohash.nix) { };

  cryptohash-sha1 = self.callPackage (./pkgs/cryptohash-sha1.nix) { };

  cryptohash-sha256 = self.callPackage (./pkgs/cryptohash-sha256.nix) { };

  crypton = self.callPackage (./pkgs/crypton.nix) { };

  crypton-connection = self.callPackage (./pkgs/crypton-connection.nix) { };

  crypton-x509 = self.callPackage (./pkgs/crypton-x509.nix) { };

  crypton-x509-store = self.callPackage (./pkgs/crypton-x509-store.nix) { };

  crypton-x509-system = self.callPackage (./pkgs/crypton-x509-system.nix) { };

  crypton-x509-validation = self.callPackage (./pkgs/crypton-x509-validation.nix) { };

  cryptonite = self.callPackage (./pkgs/cryptonite.nix) { };

  data-clist = self.callPackage (./pkgs/data-clist.nix) { };

  data-default = self.callPackage (./pkgs/data-default.nix) { };

  data-default-class = self.callPackage (./pkgs/data-default-class.nix) { };

  data-default-instances-containers = self.callPackage (./pkgs/data-default-instances-containers.nix) { };

  data-default-instances-dlist = self.callPackage (./pkgs/data-default-instances-dlist.nix) { };

  data-default-instances-old-locale = self.callPackage (./pkgs/data-default-instances-old-locale.nix) { };

  data-fix = self.callPackage (./pkgs/data-fix.nix) { };

  dec = self.callPackage (./pkgs/dec.nix) { };

  deriving-compat = self.callPackage (./pkgs/deriving-compat.nix) { };

  derp = self.callPackage (./pkgs/derp.nix) { };

  dhall = self.callPackage (./pkgs/dhall.nix) { };

  dhall-docs = self.callPackage (./pkgs/dhall-docs.nix) { };

  dhall-nixpkgs = self.callPackage (./pkgs/dhall-nixpkgs.nix) { };

  distribution-nixpkgs = self.callPackage (./pkgs/distribution-nixpkgs.nix) { };

  distributive = self.callPackage (./pkgs/distributive.nix) { };

  dlist = self.callPackage (./pkgs/dlist.nix) { };

  doctest-exitcode-stdio = self.callPackage (./pkgs/doctest-exitcode-stdio.nix) { };

  doctest-lib = self.callPackage (./pkgs/doctest-lib.nix) { };

  doctest-parallel = self.callPackage (./pkgs/doctest-parallel.nix) { };

  dotgen = self.callPackage (./pkgs/dotgen.nix) { };

  easy-file = self.callPackage (./pkgs/easy-file.nix) { };

  echo = self.callPackage (./pkgs/echo.nix) { };

  ed25519 = self.callPackage (./pkgs/ed25519.nix) { };

  edit-distance = self.callPackage (./pkgs/edit-distance.nix) { };

  either = self.callPackage (./pkgs/either.nix) { };

  email-validate = self.callPackage (./pkgs/email-validate.nix) { };

  entropy = self.callPackage (./pkgs/entropy.nix) { };

  envparse = self.callPackage (./pkgs/envparse.nix) { };

  erf = self.callPackage (./pkgs/erf.nix) { };

  extensible-exceptions = self.callPackage (./pkgs/extensible-exceptions.nix) { };

  extra = self.callPackage (./pkgs/extra.nix) { };

  fail = self.callPackage (./pkgs/fail.nix) { };

  fast-logger = self.callPackage (./pkgs/fast-logger.nix) { };

  fast-myers-diff = self.callPackage (./pkgs/fast-myers-diff.nix) { };

  feedback = self.callPackage (./pkgs/feedback.nix) { };

  file-embed = self.callPackage (./pkgs/file-embed.nix) { };

  filepattern = self.callPackage (./pkgs/filepattern.nix) { };

  fin = self.callPackage (./pkgs/fin.nix) { };

  fingertree = self.callPackage (./pkgs/fingertree.nix) { };

  fingertree-psqueue = self.callPackage (./pkgs/fingertree-psqueue.nix) { };

  first-class-families = self.callPackage (./pkgs/first-class-families.nix) { };

  flag = self.callPackage (./pkgs/flag.nix) { };

  flag-dhall-instance = self.callPackage (./pkgs/flag-dhall-instance.nix) { };

  fmlist = self.callPackage (./pkgs/fmlist.nix) { };

  foldl = self.callPackage (./pkgs/foldl.nix) { };

  foliage = self.callPackage (./pkgs/foliage.nix) { };

  formatting = self.callPackage (./pkgs/formatting.nix) { };

  foundation = self.callPackage (./pkgs/foundation.nix) { };

  free = self.callPackage (./pkgs/free.nix) { };

  fsnotify = self.callPackage (./pkgs/fsnotify.nix) { };

  generic-deriving = self.callPackage (./pkgs/generic-deriving.nix) { };

  generic-random = self.callPackage (./pkgs/generic-random.nix) { };

  generically = self.callPackage (./pkgs/generically.nix) { };

  genvalidity = self.callPackage (./pkgs/genvalidity.nix) { };

  genvalidity-hspec = self.callPackage (./pkgs/genvalidity-hspec.nix) { };

  genvalidity-property = self.callPackage (./pkgs/genvalidity-property.nix) { };

  ghc-byteorder = self.callPackage (./pkgs/ghc-byteorder.nix) { };

  ghc-paths = self.callPackage (./pkgs/ghc-paths.nix) { };

  gitlab-haskell = self.callPackage (./pkgs/gitlab-haskell.nix) { };

  gitrev = self.callPackage (./pkgs/gitrev.nix) { };

  groups = self.callPackage (./pkgs/groups.nix) { };

  hackage-db = self.callPackage (./pkgs/hackage-db.nix) { };

  hackage-security = self.callPackage (./pkgs/hackage-security.nix) { };

  half = self.callPackage (./pkgs/half.nix) { };

  happy = self.callPackage (./pkgs/happy.nix) { };

  hashable = self.callPackage (./pkgs/hashable.nix) { };

  hashing = self.callPackage (./pkgs/hashing.nix) { };

  hashmap = self.callPackage (./pkgs/hashmap.nix) { };

  haskell-lexer = self.callPackage (./pkgs/haskell-lexer.nix) { };

  haskell-src-exts = self.callPackage (./pkgs/haskell-src-exts.nix) { };

  haskell-src-meta = self.callPackage (./pkgs/haskell-src-meta.nix) { };

  heaps = self.callPackage (./pkgs/heaps.nix) { };

  hedgehog = self.callPackage (./pkgs/hedgehog.nix) { };

  hinotify = self.callPackage (./pkgs/hinotify.nix) { };

  hnix = self.callPackage (./pkgs/hnix.nix) { };

  hnix-store-core = self.callPackage (./pkgs/hnix-store-core.nix) { };

  hnix-store-remote = self.callPackage (./pkgs/hnix-store-remote.nix) { };

  hoogle = self.callPackage (./pkgs/hoogle.nix) { };

  hopenssl = self.callPackage (./pkgs/hopenssl.nix) { };

  horizon-gen-nix = self.callPackage (./pkgs/horizon-gen-nix.nix) { };

  horizon-spec = self.callPackage (./pkgs/horizon-spec.nix) { };

  horizon-spec-lens = self.callPackage (./pkgs/horizon-spec-lens.nix) { };

  horizon-spec-pretty = self.callPackage (./pkgs/horizon-spec-pretty.nix) { };

  hostname = self.callPackage (./pkgs/hostname.nix) { };

  hourglass = self.callPackage (./pkgs/hourglass.nix) { };

  hpack = self.callPackage (./pkgs/hpack.nix) { };

  hscolour = self.callPackage (./pkgs/hscolour.nix) { };

  hspec = self.callPackage (./pkgs/hspec.nix) { };

  hspec-api = self.callPackage (./pkgs/hspec-api.nix) { };

  hspec-core = self.callPackage (./pkgs/hspec-core.nix) { };

  hspec-discover = self.callPackage (./pkgs/hspec-discover.nix) { };

  hspec-expectations = self.callPackage (./pkgs/hspec-expectations.nix) { };

  hspec-hedgehog = self.callPackage (./pkgs/hspec-hedgehog.nix) { };

  hspec-megaparsec = self.callPackage (./pkgs/hspec-megaparsec.nix) { };

  hspec-meta = self.callPackage (./pkgs/hspec-meta.nix) { };

  hspec-smallcheck = self.callPackage (./pkgs/hspec-smallcheck.nix) { };

  html-entity-map = self.callPackage (./pkgs/html-entity-map.nix) { };

  http-client = self.callPackage (./pkgs/http-client.nix) { };

  http-client-tls = self.callPackage (./pkgs/http-client-tls.nix) { };

  http-conduit = self.callPackage (./pkgs/http-conduit.nix) { };

  http-date = self.callPackage (./pkgs/http-date.nix) { };

  http-types = self.callPackage (./pkgs/http-types.nix) { };

  http2 = self.callPackage (./pkgs/http2.nix) { };

  httpd-shed = self.callPackage (./pkgs/httpd-shed.nix) { };

  ieee754 = self.callPackage (./pkgs/ieee754.nix) { };

  indexed-profunctors = self.callPackage (./pkgs/indexed-profunctors.nix) { };

  indexed-traversable = self.callPackage (./pkgs/indexed-traversable.nix) { };

  indexed-traversable-instances = self.callPackage (./pkgs/indexed-traversable-instances.nix) { };

  infer-license = self.callPackage (./pkgs/infer-license.nix) { };

  ini = self.callPackage (./pkgs/ini.nix) { };

  inspection-testing = self.callPackage (./pkgs/inspection-testing.nix) { };

  integer-conversion = self.callPackage (./pkgs/integer-conversion.nix) { };

  integer-logarithms = self.callPackage (./pkgs/integer-logarithms.nix) { };

  interpolate = self.callPackage (./pkgs/interpolate.nix) { };

  invariant = self.callPackage (./pkgs/invariant.nix) { };

  iproute = self.callPackage (./pkgs/iproute.nix) { };

  jailbreak-cabal = self.callPackage (./pkgs/jailbreak-cabal.nix) { };

  js-dgtable = self.callPackage (./pkgs/js-dgtable.nix) { };

  js-flot = self.callPackage (./pkgs/js-flot.nix) { };

  js-jquery = self.callPackage (./pkgs/js-jquery.nix) { };

  kan-extensions = self.callPackage (./pkgs/kan-extensions.nix) { };

  keys = self.callPackage (./pkgs/keys.nix) { };

  language-haskell-extract = self.callPackage (./pkgs/language-haskell-extract.nix) { };

  language-nix = self.callPackage (./pkgs/language-nix.nix) { };

  lens = self.callPackage (./pkgs/lens.nix) { };

  lens-aeson = self.callPackage (./pkgs/lens-aeson.nix) { };

  lens-family = self.callPackage (./pkgs/lens-family.nix) { };

  lens-family-core = self.callPackage (./pkgs/lens-family-core.nix) { };

  lens-family-th = self.callPackage (./pkgs/lens-family-th.nix) { };

  libxml = self.callPackage (./pkgs/libxml.nix) { };

  libyaml = self.callPackage (./pkgs/libyaml.nix) { };

  lifted-async = self.callPackage (./pkgs/lifted-async.nix) { };

  lifted-base = self.callPackage (./pkgs/lifted-base.nix) { };

  logging-facade = self.callPackage (./pkgs/logging-facade.nix) { };

  logict = self.callPackage (./pkgs/logict.nix) { };

  lucid = self.callPackage (./pkgs/lucid.nix) { };

  lukko = self.callPackage (./pkgs/lukko.nix) { };

  managed = self.callPackage (./pkgs/managed.nix) { };

  markdown-unlit = self.callPackage (./pkgs/markdown-unlit.nix) { };

  math-functions = self.callPackage (./pkgs/math-functions.nix) { };

  megaparsec = self.callPackage (./pkgs/megaparsec.nix) { };

  memory = self.callPackage (./pkgs/memory.nix) { };

  mersenne-random = self.callPackage (./pkgs/mersenne-random.nix) { };

  microlens = self.callPackage (./pkgs/microlens.nix) { };

  microlens-mtl = self.callPackage (./pkgs/microlens-mtl.nix) { };

  microlens-th = self.callPackage (./pkgs/microlens-th.nix) { };

  mime-types = self.callPackage (./pkgs/mime-types.nix) { };

  mmap = self.callPackage (./pkgs/mmap.nix) { };

  mmark = self.callPackage (./pkgs/mmark.nix) { };

  mmorph = self.callPackage (./pkgs/mmorph.nix) { };

  mockery = self.callPackage (./pkgs/mockery.nix) { };

  modern-uri = self.callPackage (./pkgs/modern-uri.nix) { };

  monad-control = self.callPackage (./pkgs/monad-control.nix) { };

  monad-logger = self.callPackage (./pkgs/monad-logger.nix) { };

  monad-loops = self.callPackage (./pkgs/monad-loops.nix) { };

  monad-par = self.callPackage (./pkgs/monad-par.nix) { };

  monad-par-extras = self.callPackage (./pkgs/monad-par-extras.nix) { };

  monad-parallel = self.callPackage (./pkgs/monad-parallel.nix) { };

  monad-peel = self.callPackage (./pkgs/monad-peel.nix) { };

  monadlist = self.callPackage (./pkgs/monadlist.nix) { };

  mono-traversable = self.callPackage (./pkgs/mono-traversable.nix) { };

  mtl-compat = self.callPackage (./pkgs/mtl-compat.nix) { };

  mwc-random = self.callPackage (./pkgs/mwc-random.nix) { };

  nanospec = self.callPackage (./pkgs/nanospec.nix) { };

  nats = self.callPackage (./pkgs/nats.nix) { };

  neat-interpolation = self.callPackage (./pkgs/neat-interpolation.nix) { };

  network = self.callPackage (./pkgs/network.nix) { };

  network-bsd = self.callPackage (./pkgs/network-bsd.nix) { };

  network-byte-order = self.callPackage (./pkgs/network-byte-order.nix) { };

  network-control = self.callPackage (./pkgs/network-control.nix) { };

  network-run = self.callPackage (./pkgs/network-run.nix) { };

  network-uri = self.callPackage (./pkgs/network-uri.nix) { };

  nix-derivation = self.callPackage (./pkgs/nix-derivation.nix) { };

  nothunks = self.callPackage (./pkgs/nothunks.nix) { };

  old-locale = self.callPackage (./pkgs/old-locale.nix) { };

  old-time = self.callPackage (./pkgs/old-time.nix) { };

  open-browser = self.callPackage (./pkgs/open-browser.nix) { };

  optics-core = self.callPackage (./pkgs/optics-core.nix) { };

  optional-args = self.callPackage (./pkgs/optional-args.nix) { };

  optparse-applicative = self.callPackage (./pkgs/optparse-applicative.nix) { };

  os-string = self.callPackage (./pkgs/os-string.nix) { };

  parallel = self.callPackage (./pkgs/parallel.nix) { };

  parsec-class = self.callPackage (./pkgs/parsec-class.nix) { };

  parser-combinators = self.callPackage (./pkgs/parser-combinators.nix) { };

  parsers = self.callPackage (./pkgs/parsers.nix) { };

  path = self.callPackage (./pkgs/path.nix) { };

  path-dhall-instance = self.callPackage (./pkgs/path-dhall-instance.nix) { };

  path-io = self.callPackage (./pkgs/path-io.nix) { };

  patience = self.callPackage (./pkgs/patience.nix) { };

  pcg-random = self.callPackage (./pkgs/pcg-random.nix) { };

  pcre-light = self.callPackage (./pkgs/pcre-light.nix) { };

  pem = self.callPackage (./pkgs/pem.nix) { };

  pgp-wordlist = self.callPackage (./pkgs/pgp-wordlist.nix) { };

  pointed = self.callPackage (./pkgs/pointed.nix) { };

  pooled-io = self.callPackage (./pkgs/pooled-io.nix) { };

  pretty-hex = self.callPackage (./pkgs/pretty-hex.nix) { };

  pretty-show = self.callPackage (./pkgs/pretty-show.nix) { };

  pretty-simple = self.callPackage (./pkgs/pretty-simple.nix) { };

  prettyprinter = self.callPackage (./pkgs/prettyprinter.nix) { };

  prettyprinter-ansi-terminal = self.callPackage (./pkgs/prettyprinter-ansi-terminal.nix) { };

  prettyprinter-compat-ansi-wl-pprint = self.callPackage (./pkgs/prettyprinter-compat-ansi-wl-pprint.nix) { };

  primitive = self.callPackage (./pkgs/primitive.nix) { };

  primitive-addr = self.callPackage (./pkgs/primitive-addr.nix) { };

  process-extras = self.callPackage (./pkgs/process-extras.nix) { };

  procex = self.callPackage (./pkgs/procex.nix) { };

  profunctors = self.callPackage (./pkgs/profunctors.nix) { };

  psqueues = self.callPackage (./pkgs/psqueues.nix) { };

  pureMD5 = self.callPackage (./pkgs/pureMD5.nix) { };

  quickcheck-classes = self.callPackage (./pkgs/quickcheck-classes.nix) { };

  quickcheck-classes-base = self.callPackage (./pkgs/quickcheck-classes-base.nix) { };

  quickcheck-instances = self.callPackage (./pkgs/quickcheck-instances.nix) { };

  quickcheck-io = self.callPackage (./pkgs/quickcheck-io.nix) { };

  quickcheck-text = self.callPackage (./pkgs/quickcheck-text.nix) { };

  quickcheck-unicode = self.callPackage (./pkgs/quickcheck-unicode.nix) { };

  random = self.callPackage (./pkgs/random.nix) { };

  random-bytestring = self.callPackage (./pkgs/random-bytestring.nix) { };

  random-shuffle = self.callPackage (./pkgs/random-shuffle.nix) { };

  raw-strings-qq = self.callPackage (./pkgs/raw-strings-qq.nix) { };

  rdtsc = self.callPackage (./pkgs/rdtsc.nix) { };

  rebase = self.callPackage (./pkgs/rebase.nix) { };

  recv = self.callPackage (./pkgs/recv.nix) { };

  reducers = self.callPackage (./pkgs/reducers.nix) { };

  ref-tf = self.callPackage (./pkgs/ref-tf.nix) { };

  reflection = self.callPackage (./pkgs/reflection.nix) { };

  regex-base = self.callPackage (./pkgs/regex-base.nix) { };

  regex-posix = self.callPackage (./pkgs/regex-posix.nix) { };

  regex-tdfa = self.callPackage (./pkgs/regex-tdfa.nix) { };

  relude = self.callPackage (./pkgs/relude.nix) { };

  repline = self.callPackage (./pkgs/repline.nix) { };

  rere = self.callPackage (./pkgs/rere.nix) { };

  rerebase = self.callPackage (./pkgs/rerebase.nix) { };

  resolv = self.callPackage (./pkgs/resolv.nix) { };

  resourcet = self.callPackage (./pkgs/resourcet.nix) { };

  retry = self.callPackage (./pkgs/retry.nix) { };

  safe = self.callPackage (./pkgs/safe.nix) { };

  safe-coloured-text = self.callPackage (./pkgs/safe-coloured-text.nix) { };

  safe-coloured-text-layout = self.callPackage (./pkgs/safe-coloured-text-layout.nix) { };

  safe-coloured-text-terminfo = self.callPackage (./pkgs/safe-coloured-text-terminfo.nix) { };

  safe-exceptions = self.callPackage (./pkgs/safe-exceptions.nix) { };

  saltine = self.callPackage (./pkgs/saltine.nix) { };

  sandwich = self.callPackage (./pkgs/sandwich.nix) { };

  scientific = self.callPackage (./pkgs/scientific.nix) { };

  selective = self.callPackage (./pkgs/selective.nix) { };

  semaphore-compat = self.callPackage (./pkgs/semaphore-compat.nix) { };

  semialign = self.callPackage (./pkgs/semialign.nix) { };

  semigroupoids = self.callPackage (./pkgs/semigroupoids.nix) { };

  semigroups = self.callPackage (./pkgs/semigroups.nix) { };

  semirings = self.callPackage (./pkgs/semirings.nix) { };

  serialise = self.callPackage (./pkgs/serialise.nix) { };

  setenv = self.callPackage (./pkgs/setenv.nix) { };

  shake = self.callPackage (./pkgs/shake.nix) { };

  silently = self.callPackage (./pkgs/silently.nix) { };

  simple-reflect = self.callPackage (./pkgs/simple-reflect.nix) { };

  simple-sendfile = self.callPackage (./pkgs/simple-sendfile.nix) { };

  singleton-bool = self.callPackage (./pkgs/singleton-bool.nix) { };

  smallcheck = self.callPackage (./pkgs/smallcheck.nix) { };

  socks = self.callPackage (./pkgs/socks.nix) { };

  some = self.callPackage (./pkgs/some.nix) { };

  special-values = self.callPackage (./pkgs/special-values.nix) { };

  split = self.callPackage (./pkgs/split.nix) { };

  splitmix = self.callPackage (./pkgs/splitmix.nix) { };

  spoon = self.callPackage (./pkgs/spoon.nix) { };

  stache = self.callPackage (./pkgs/stache.nix) { };

  stm-chans = self.callPackage (./pkgs/stm-chans.nix) { };

  storable-record = self.callPackage (./pkgs/storable-record.nix) { };

  storable-tuple = self.callPackage (./pkgs/storable-tuple.nix) { };

  store = self.callPackage (./pkgs/store.nix) { };

  store-core = self.callPackage (./pkgs/store-core.nix) { };

  streaming-commons = self.callPackage (./pkgs/streaming-commons.nix) { };

  strict = self.callPackage (./pkgs/strict.nix) { };

  string-interpolate = self.callPackage (./pkgs/string-interpolate.nix) { };

  string-qq = self.callPackage (./pkgs/string-qq.nix) { };

  stringbuilder = self.callPackage (./pkgs/stringbuilder.nix) { };

  svg-builder = self.callPackage (./pkgs/svg-builder.nix) { };

  syb = self.callPackage (./pkgs/syb.nix) { };

  sydtest = self.callPackage (./pkgs/sydtest.nix) { };

  sydtest-discover = self.callPackage (./pkgs/sydtest-discover.nix) { };

  tagged = self.callPackage (./pkgs/tagged.nix) { };

  tar = self.callPackage (./pkgs/tar.nix) { };

  tasty = self.callPackage (./pkgs/tasty.nix) { };

  tasty-bench = self.callPackage (./pkgs/tasty-bench.nix) { };

  tasty-discover = self.callPackage (./pkgs/tasty-discover.nix) { };

  tasty-expected-failure = self.callPackage (./pkgs/tasty-expected-failure.nix) { };

  tasty-golden = self.callPackage (./pkgs/tasty-golden.nix) { };

  tasty-hedgehog = self.callPackage (./pkgs/tasty-hedgehog.nix) { };

  tasty-hspec = self.callPackage (./pkgs/tasty-hspec.nix) { };

  tasty-hunit = self.callPackage (./pkgs/tasty-hunit.nix) { };

  tasty-inspection-testing = self.callPackage (./pkgs/tasty-inspection-testing.nix) { };

  tasty-kat = self.callPackage (./pkgs/tasty-kat.nix) { };

  tasty-quickcheck = self.callPackage (./pkgs/tasty-quickcheck.nix) { };

  tasty-silver = self.callPackage (./pkgs/tasty-silver.nix) { };

  tasty-smallcheck = self.callPackage (./pkgs/tasty-smallcheck.nix) { };

  tasty-th = self.callPackage (./pkgs/tasty-th.nix) { };

  temporary = self.callPackage (./pkgs/temporary.nix) { };

  terminal-size = self.callPackage (./pkgs/terminal-size.nix) { };

  test-framework = self.callPackage (./pkgs/test-framework.nix) { };

  test-framework-hunit = self.callPackage (./pkgs/test-framework-hunit.nix) { };

  test-framework-quickcheck2 = self.callPackage (./pkgs/test-framework-quickcheck2.nix) { };

  test-framework-th = self.callPackage (./pkgs/test-framework-th.nix) { };

  text-conversions = self.callPackage (./pkgs/text-conversions.nix) { };

  text-iso8601 = self.callPackage (./pkgs/text-iso8601.nix) { };

  text-manipulate = self.callPackage (./pkgs/text-manipulate.nix) { };

  text-metrics = self.callPackage (./pkgs/text-metrics.nix) { };

  text-short = self.callPackage (./pkgs/text-short.nix) { };

  text-zipper = self.callPackage (./pkgs/text-zipper.nix) { };

  tf-random = self.callPackage (./pkgs/tf-random.nix) { };

  th-abstraction = self.callPackage (./pkgs/th-abstraction.nix) { };

  th-compat = self.callPackage (./pkgs/th-compat.nix) { };

  th-env = self.callPackage (./pkgs/th-env.nix) { };

  th-expand-syns = self.callPackage (./pkgs/th-expand-syns.nix) { };

  th-lift = self.callPackage (./pkgs/th-lift.nix) { };

  th-lift-instances = self.callPackage (./pkgs/th-lift-instances.nix) { };

  th-orphans = self.callPackage (./pkgs/th-orphans.nix) { };

  th-reify-many = self.callPackage (./pkgs/th-reify-many.nix) { };

  th-utilities = self.callPackage (./pkgs/th-utilities.nix) { };

  these = self.callPackage (./pkgs/these.nix) { };

  time-compat = self.callPackage (./pkgs/time-compat.nix) { };

  time-manager = self.callPackage (./pkgs/time-manager.nix) { };

  tls = self.callPackage (./pkgs/tls.nix) { };

  tls-session-manager = self.callPackage (./pkgs/tls-session-manager.nix) { };

  tomland = self.callPackage (./pkgs/tomland.nix) { };

  topograph = self.callPackage (./pkgs/topograph.nix) { };

  transformers-base = self.callPackage (./pkgs/transformers-base.nix) { };

  transformers-compat = self.callPackage (./pkgs/transformers-compat.nix) { };

  tree-diff = self.callPackage (./pkgs/tree-diff.nix) { };

  trifecta = self.callPackage (./pkgs/trifecta.nix) { };

  turtle = self.callPackage (./pkgs/turtle.nix) { };

  type-equality = self.callPackage (./pkgs/type-equality.nix) { };

  typed-process = self.callPackage (./pkgs/typed-process.nix) { };

  unbounded-delays = self.callPackage (./pkgs/unbounded-delays.nix) { };

  uniplate = self.callPackage (./pkgs/uniplate.nix) { };

  universe-base = self.callPackage (./pkgs/universe-base.nix) { };

  unix-compat = self.callPackage (./pkgs/unix-compat.nix) { };

  unix-time = self.callPackage (./pkgs/unix-time.nix) { };

  unliftio = self.callPackage (./pkgs/unliftio.nix) { };

  unliftio-core = self.callPackage (./pkgs/unliftio-core.nix) { };

  unordered-containers = self.callPackage (./pkgs/unordered-containers.nix) { };

  unsafe = self.callPackage (./pkgs/unsafe.nix) { };

  uri-encode = self.callPackage (./pkgs/uri-encode.nix) { };

  utf8-string = self.callPackage (./pkgs/utf8-string.nix) { };

  utility-ht = self.callPackage (./pkgs/utility-ht.nix) { };

  uuid-types = self.callPackage (./pkgs/uuid-types.nix) { };

  validation-selective = self.callPackage (./pkgs/validation-selective.nix) { };

  validity = self.callPackage (./pkgs/validity.nix) { };

  validity-aeson = self.callPackage (./pkgs/validity-aeson.nix) { };

  validity-bytestring = self.callPackage (./pkgs/validity-bytestring.nix) { };

  validity-containers = self.callPackage (./pkgs/validity-containers.nix) { };

  validity-scientific = self.callPackage (./pkgs/validity-scientific.nix) { };

  validity-text = self.callPackage (./pkgs/validity-text.nix) { };

  validity-unordered-containers = self.callPackage (./pkgs/validity-unordered-containers.nix) { };

  validity-vector = self.callPackage (./pkgs/validity-vector.nix) { };

  vault = self.callPackage (./pkgs/vault.nix) { };

  vec = self.callPackage (./pkgs/vec.nix) { };

  vector = self.callPackage (./pkgs/vector.nix) { };

  vector-algorithms = self.callPackage (./pkgs/vector-algorithms.nix) { };

  vector-binary-instances = self.callPackage (./pkgs/vector-binary-instances.nix) { };

  vector-instances = self.callPackage (./pkgs/vector-instances.nix) { };

  vector-stream = self.callPackage (./pkgs/vector-stream.nix) { };

  vector-th-unbox = self.callPackage (./pkgs/vector-th-unbox.nix) { };

  version-natural = self.callPackage (./pkgs/version-natural.nix) { };

  version-natural-dhall-instance = self.callPackage (./pkgs/version-natural-dhall-instance.nix) { };

  void = self.callPackage (./pkgs/void.nix) { };

  vty = self.callPackage (./pkgs/vty.nix) { };

  vty-crossplatform = self.callPackage (./pkgs/vty-crossplatform.nix) { };

  vty-unix = self.callPackage (./pkgs/vty-unix.nix) { };

  wai = self.callPackage (./pkgs/wai.nix) { };

  wai-conduit = self.callPackage (./pkgs/wai-conduit.nix) { };

  wai-logger = self.callPackage (./pkgs/wai-logger.nix) { };

  warp = self.callPackage (./pkgs/warp.nix) { };

  warp-tls = self.callPackage (./pkgs/warp-tls.nix) { };

  weigh = self.callPackage (./pkgs/weigh.nix) { };

  with-utf8 = self.callPackage (./pkgs/with-utf8.nix) { };

  witherable = self.callPackage (./pkgs/witherable.nix) { };

  wl-pprint-annotated = self.callPackage (./pkgs/wl-pprint-annotated.nix) { };

  word-wrap = self.callPackage (./pkgs/word-wrap.nix) { };

  word8 = self.callPackage (./pkgs/word8.nix) { };

  x509 = self.callPackage (./pkgs/x509.nix) { };

  x509-store = self.callPackage (./pkgs/x509-store.nix) { };

  x509-system = self.callPackage (./pkgs/x509-system.nix) { };

  x509-validation = self.callPackage (./pkgs/x509-validation.nix) { };

  xml = self.callPackage (./pkgs/xml.nix) { };

  yaml = self.callPackage (./pkgs/yaml.nix) { };

  zlib = self.callPackage (./pkgs/zlib.nix) { };

}
