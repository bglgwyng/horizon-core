let H =
      https://gitlab.horizon-haskell.net/dhall/horizon-spec/-/raw/0.10.0/horizon-spec/package.dhall

let packages =
      { Cabal =
          H.callGit
            "https://gitlab.haskell.org/ghc/packages/Cabal"
            "d53b4d46c51f5162e84765fd69d9c8806eea15b1"
            (Some "Cabal/")
      , Cabal-QuickCheck =
          H.callGit
            "https://gitlab.haskell.org/ghc/packages/Cabal"
            "d53b4d46c51f5162e84765fd69d9c8806eea15b1"
            (Some "Cabal-QuickCheck/")
      , Cabal-described =
          H.callGit
            "https://gitlab.haskell.org/ghc/packages/Cabal"
            "d53b4d46c51f5162e84765fd69d9c8806eea15b1"
            (Some "Cabal-described/")
      , Cabal-syntax =
          H.callGit
            "https://gitlab.haskell.org/ghc/packages/Cabal"
            "d53b4d46c51f5162e84765fd69d9c8806eea15b1"
            (Some "Cabal-syntax/")
      , Cabal-tree-diff =
          H.callGit
            "https://gitlab.haskell.org/ghc/packages/Cabal"
            "d53b4d46c51f5162e84765fd69d9c8806eea15b1"
            (Some "Cabal-tree-diff/")
      , ChasingBottoms = H.callHackage "ChasingBottoms" "1.3.1.12"
      , Diff = H.callHackage "Diff" "0.4.1"
      , Glob = H.callHackage "Glob" "0.10.2"
      , HTTP = H.callHackage "HTTP" "4000.4.1"
      , HUnit = H.callHackage "HUnit" "1.6.2.0"
      , ListLike = H.callHackage "ListLike" "4.7.8"
      , MonadRandom = H.callHackage "MonadRandom" "0.6"
      , OneTuple = H.callHackage "OneTuple" "0.4.1.1"
      , PSQueue = H.callHackage "PSQueue" "1.1.1"
      , QuickCheck = H.callHackage "QuickCheck" "2.14.2"
      , SHA = H.callHackage "SHA" "1.6.4.4"
      , StateVar = H.callHackage "StateVar" "1.2.2"
      , abstract-deque = H.callHackage "abstract-deque" "0.3"
      , abstract-par = H.callHackage "abstract-par" "0.3.3"
      , adjunctions = H.callHackage "adjunctions" "4.4.2"
      , aeson = H.callHackage "aeson" "2.1.2.1"
      , aeson-pretty = H.callHackage "aeson-pretty" "0.8.9"
      , ansi-terminal = H.callHackage "ansi-terminal" "0.11.5"
      , ansi-terminal-types = H.callHackage "ansi-terminal-types" "0.11.5"
      , ansi-wl-pprint = H.callHackage "ansi-wl-pprint" "0.6.9"
      , appar = H.callHackage "appar" "0.1.8"
      , asn1-encoding = H.callHackage "asn1-encoding" "0.9.6"
      , asn1-parse = H.callHackage "asn1-parse" "0.9.5"
      , asn1-types = H.callHackage "asn1-types" "0.3.4"
      , assoc = H.callHackage "assoc" "1.1"
      , async = H.callHackage "async" "2.2.4"
      , atomic-primops = H.callHackage "atomic-primops" "0.8.4"
      , atomic-write = H.callHackage "atomic-write" "0.2.0.7"
      , attoparsec = H.callHackage "attoparsec" "0.14.4"
      , auto-update = H.callHackage "auto-update" "0.1.6"
      , autodocodec = H.callHackage "autodocodec" "0.2.0.3"
      , autodocodec-schema = H.callHackage "autodocodec-schema" "0.1.0.3"
      , autodocodec-yaml = H.callHackage "autodocodec-yaml" "0.2.0.3"
      , barbies = H.callHackage "barbies" "2.0.4.0"
      , base-compat = H.callHackage "base-compat" "0.13.0"
      , base-compat-batteries = H.callHackage "base-compat-batteries" "0.13.0"
      , base-orphans = H.callHackage "base-orphans" "0.9.0"
      , base16-bytestring = H.callHackage "base16-bytestring" "1.0.2.0"
      , base64-bytestring = H.callHackage "base64-bytestring" "1.2.1.0"
      , basement = H.callHackage "basement" "0.0.15"
      , bifunctors = H.callHackage "bifunctors" "5.6.1"
      , bimap = H.callHackage "bimap" "0.5.0"
      , bitvec = H.callHackage "bitvec" "1.1.4.0"
      , blaze-builder = H.callHackage "blaze-builder" "0.4.2.2"
      , blaze-html = H.callHackage "blaze-html" "0.9.1.2"
      , blaze-markup = H.callHackage "blaze-markup" "0.8.2.8"
      , boring = H.callHackage "boring" "0.2.1"
      , bsb-http-chunked = H.callHackage "bsb-http-chunked" "0.0.0.4"
      , byteable = H.callHackage "byteable" "0.1.1"
      , byteorder = H.callHackage "byteorder" "1.0.4"
      , bytestring-builder = H.callHackage "bytestring-builder" "0.10.8.2.0"
      , bytestring-handle = H.callHackage "bytestring-handle" "0.1.0.6"
      , cabal-doctest = H.callHackage "cabal-doctest" "1.0.9"
      , cabal2nix = H.callHackage "cabal2nix" "2.19.1"
      , call-stack = H.callHackage "call-stack" "0.4.0"
      , case-insensitive = H.callHackage "case-insensitive" "1.2.1.0"
      , cborg = H.callHackage "cborg" "0.2.8.0"
      , cborg-json = H.callHackage "cborg-json" "0.2.5.0"
      , cereal = H.callHackage "cereal" "0.5.8.3"
      , cereal-vector = H.callHackage "cereal-vector" "0.2.0.1"
      , charset = H.callHackage "charset" "0.3.9"
      , chell = H.callHackage "chell" "0.5.0.1"
      , chell-quickcheck = H.callHackage "chell-quickcheck" "0.2.5.3"
      , clock = H.callHackage "clock" "0.8.3"
      , cmdargs = H.callHackage "cmdargs" "0.10.22"
      , code-page = H.callHackage "code-page" "0.2.1"
      , colour = H.callHackage "colour" "2.3.6"
      , comonad = H.callHackage "comonad" "5.0.8"
      , concurrent-output = H.callHackage "concurrent-output" "1.10.17"
      , conduit = H.callHackage "conduit" "1.3.4.3"
      , conduit-extra = H.callHackage "conduit-extra" "1.3.6"
      , config-ini = H.callHackage "config-ini" "0.2.5.0"
      , connection = H.callHackage "connection" "0.3.1"
      , constraints = H.callHackage "constraints" "0.13.4"
      , contravariant = H.callHackage "contravariant" "1.5.5"
      , cookie = H.callHackage "cookie" "0.4.6"
      , criterion-measurement = H.callHackage "criterion-measurement" "0.2.1.0"
      , crypto-api = H.callHackage "crypto-api" "0.13.3"
      , crypto-api-tests = H.callHackage "crypto-api-tests" "0.3"
      , cryptohash = H.callHackage "cryptohash" "0.11.9"
      , cryptohash-sha256 = H.callHackage "cryptohash-sha256" "0.11.102.1"
      , cryptonite = H.callHackage "cryptonite" "0.30"
      , data-clist = H.callHackage "data-clist" "0.2"
      , data-default = H.callHackage "data-default" "0.7.1.1"
      , data-default-class = H.callHackage "data-default-class" "0.1.2.0"
      , data-default-instances-containers =
          H.callHackage "data-default-instances-containers" "0.0.1"
      , data-default-instances-dlist =
          H.callHackage "data-default-instances-dlist" "0.0.1"
      , data-default-instances-old-locale =
          H.callHackage "data-default-instances-old-locale" "0.0.1"
      , data-fix = H.callHackage "data-fix" "0.3.2"
      , dec = H.callHackage "dec" "0.0.5"
      , derp = H.callHackage "derp" "0.1.6"
      , dhall =
          H.callGit
            "https://github.com/locallycompact/dhall-haskell"
            "36c0919ef36844388b0f095067007adce6ad5ef1"
            (Some "dhall/")
      , distribution-nixpkgs = H.callHackage "distribution-nixpkgs" "1.7.0.1"
      , distributive = H.callHackage "distributive" "0.6.2.1"
      , dlist = H.callHackage "dlist" "1.0"
      , doctest-exitcode-stdio = H.callHackage "doctest-exitcode-stdio" "0.0"
      , doctest-lib = H.callHackage "doctest-lib" "0.1"
      , doctest-parallel = H.callHackage "doctest-parallel" "0.3.0.1"
      , dotgen = H.callHackage "dotgen" "0.4.3"
      , easy-file = H.callHackage "easy-file" "0.2.3"
      , either = H.callHackage "either" "5.0.2"
      , entropy = H.callHackage "entropy" "0.4.1.10"
      , envparse = H.callHackage "envparse" "0.5.0"
      , erf = H.callHackage "erf" "2.0.0.0"
      , extensible-exceptions = H.callHackage "extensible-exceptions" "0.1.1.4"
      , extra = H.callHackage "extra" "1.7.12"
      , fail = H.callHackage "fail" "4.9.0.0"
      , fast-logger = H.callHackage "fast-logger" "3.2.1"
      , fin = H.callHackage "fin" "0.3"
      , fingertree = H.callHackage "fingertree" "0.1.5.0"
      , fingertree-psqueue =
          H.callGit
            "https://gitlab.rescue.horizon-haskell.net/hackage/fingertree-psqueue"
            "d466b18e18d706dc1373ed2894c1e20ea2826329"
            (None H.Subdir)
      , first-class-families = H.callHackage "first-class-families" "0.8.0.1"
      , flag = H.callHackage "flag" "0.1.0.0"
      , flag-dhall-instance = H.callHackage "flag-dhall-instance" "0.1.0.1"
      , fmlist = H.callHackage "fmlist" "0.9.4"
      , foldl = H.callHackage "foldl" "1.4.14"
      , foundation =
          H.callGit
            "https://gitlab.rescue.horizon-haskell.net/hackage/foundation"
            "d3136f4bb8b69e273535352620e53f2196941b35"
            (Some "foundation/")
      , free = H.callHackage "free" "5.2"
      , generic-deriving = H.callHackage "generic-deriving" "1.14.3"
      , generic-random = H.callHackage "generic-random" "1.5.0.1"
      , generically = H.callHackage "generically" "0.1.1"
      , genvalidity = H.callHackage "genvalidity" "1.1.0.0"
      , genvalidity-hspec = H.callHackage "genvalidity-hspec" "1.0.0.2"
      , genvalidity-property = H.callHackage "genvalidity-property" "1.0.0.0"
      , ghc-byteorder = H.callHackage "ghc-byteorder" "4.11.0.0.10"
      , ghc-paths = H.callHackage "ghc-paths" "0.1.0.12"
      , gitlab-haskell = H.callHackage "gitlab-haskell" "1.0.0.1"
      , hackage-db = H.callHackage "hackage-db" "2.1.2"
      , half = H.callHackage "half" "0.3.1"
      , happy =
          H.callGit
            "https://github.com/haskell/happy/"
            "de9b68cb2982502f96a6acbca5275e2db618f0db"
            (None H.Subdir)
      , happy-backend-glr =
          H.callGit
            "https://github.com/haskell/happy"
            "de9b68cb2982502f96a6acbca5275e2db618f0db"
            (Some "packages/backend-glr/")
      , happy-backend-lalr =
          H.callGit
            "https://github.com/haskell/happy"
            "de9b68cb2982502f96a6acbca5275e2db618f0db"
            (Some "packages/backend-lalr/")
      , happy-codegen-common =
          H.callGit
            "https://github.com/haskell/happy"
            "de9b68cb2982502f96a6acbca5275e2db618f0db"
            (Some "packages/codegen-common/")
      , happy-frontend =
          ( H.callGit
              "https://github.com/haskell/happy"
              "de9b68cb2982502f96a6acbca5275e2db618f0db"
              (Some "packages/frontend/")
          )
        with flags = [ H.CabalFlag.Disable "bootstrap" ]
      , happy-grammar =
          H.callGit
            "https://github.com/haskell/happy"
            "de9b68cb2982502f96a6acbca5275e2db618f0db"
            (Some "packages/grammar/")
      , happy-tabular =
          H.callGit
            "https://github.com/haskell/happy"
            "de9b68cb2982502f96a6acbca5275e2db618f0db"
            (Some "packages/tabular/")
      , hashable = H.callHackage "hashable" "1.4.2.0"
      , hashmap = H.callHackage "hashmap" "1.3.3"
      , haskell-lexer = H.callHackage "haskell-lexer" "1.1.1"
      , haskell-src-exts = H.callHackage "haskell-src-exts" "1.23.1"
      , haskell-src-meta = H.callHackage "haskell-src-meta" "0.8.12"
      , hedgehog = H.callHackage "hedgehog" "1.2"
      , hoogle = H.callHackage "hoogle" "5.0.18.3"
      , hopenssl = H.callHackage "hopenssl" "2.2.5"
      , horizon-gen-nix =
          H.callTarball
            "https://gitlab.horizon-haskell.net/haskell/horizon-gen-nix/-/archive/0.9.0/horizon-gen-nix-0.9.0.tar.gz"
            (Some "horizon-gen-nix/")
      , horizon-spec =
          H.callTarball
            "https://gitlab.horizon-haskell.net/haskell/horizon-spec/-/archive/0.11.0/horizon-spec-0.11.0.tar.gz"
            (Some "horizon-spec/")
      , horizon-spec-lens =
          H.callTarball
            "https://gitlab.horizon-haskell.net/haskell/horizon-spec-lens/-/archive/0.2.1/horizon-spec-lens-0.2.1.tar.gz"
            (Some "horizon-spec-lens/")
      , horizon-spec-pretty =
          H.callTarball
            "https://gitlab.horizon-haskell.net/haskell/horizon-spec-pretty/-/archive/0.1.1/horizon-spec-pretty-0.1.1.tar.gz"
            (Some "horizon-spec-pretty/")
      , hostname = H.callHackage "hostname" "1.0"
      , hourglass = H.callHackage "hourglass" "0.2.12"
      , hpack = H.callHackage "hpack" "0.35.2"
      , hscolour = H.callHackage "hscolour" "1.24.4"
      , hspec = H.callHackage "hspec" "2.10.10"
      , hspec-core =
          H.callGit
            "https://github.com/locallycompact/hspec"
            "2cb2180285718f12fff3567b43c654218268f184"
            (Some "hspec-core/")
      , hspec-discover = H.callHackage "hspec-discover" "2.10.10"
      , hspec-expectations = H.callHackage "hspec-expectations" "0.8.2"
      , hspec-meta = H.callHackage "hspec-meta" "2.10.5"
      , hspec-smallcheck = H.callHackage "hspec-smallcheck" "0.5.3"
      , http-client = H.callHackage "http-client" "0.7.13.1"
      , http-client-tls = H.callHackage "http-client-tls" "0.3.6.1"
      , http-conduit = H.callHackage "http-conduit" "2.3.8"
      , http-date = H.callHackage "http-date" "0.0.11"
      , http-types = H.callHackage "http-types" "0.12.3"
      , http2 = H.callHackage "http2" "4.1.0"
      , httpd-shed = H.callHackage "httpd-shed" "0.4.1.1"
      , ieee754 = H.callHackage "ieee754" "0.8.0"
      , indexed-traversable = H.callHackage "indexed-traversable" "0.1.2.1"
      , indexed-traversable-instances =
          H.callHackage "indexed-traversable-instances" "0.1.1.2"
      , infer-license = H.callHackage "infer-license" "0.2.0"
      , ini = H.callHackage "ini" "0.4.2"
      , inspection-testing = H.callHackage "inspection-testing" "0.5.0.1"
      , integer-logarithms = H.callHackage "integer-logarithms" "1.0.3.1"
      , interpolate = H.callHackage "interpolate" "0.2.1"
      , invariant = H.callHackage "invariant" "0.6.1"
      , iproute = H.callHackage "iproute" "1.7.12"
      , jailbreak-cabal = H.callHackage "jailbreak-cabal" "1.4"
      , js-flot = H.callHackage "js-flot" "0.8.3"
      , js-jquery = H.callHackage "js-jquery" "3.3.1"
      , kan-extensions = H.callHackage "kan-extensions" "5.2.5"
      , language-haskell-extract =
          H.callGit
            "https://github.com/chessai/template-helper"
            "f654f1e7ef47c591bb5ea23f1234289f99d09d05"
            (None H.Subdir)
      , language-nix = H.callHackage "language-nix" "2.2.0"
      , lens = H.callHackage "lens" "5.2.2"
      , lens-aeson = H.callHackage "lens-aeson" "1.2.2"
      , lens-family-core = H.callHackage "lens-family-core" "2.1.2"
      , libxml = H.callHackage "libxml" "0.1.1"
      , libyaml = H.callHackage "libyaml" "0.1.2"
      , lifted-async = H.callHackage "lifted-async" "0.10.2.4"
      , lifted-base = H.callHackage "lifted-base" "0.2.3.12"
      , logging-facade = H.callHackage "logging-facade" "0.3.1"
      , logict = H.callHackage "logict" "0.8.0.0"
      , managed = H.callHackage "managed" "1.0.10"
      , math-functions = H.callHackage "math-functions" "0.3.4.2"
      , megaparsec = H.callHackage "megaparsec" "9.3.0"
      , memory = H.callHackage "memory" "0.18.0"
      , mersenne-random = H.callHackage "mersenne-random" "1.0.0.1"
      , microlens = H.callHackage "microlens" "0.4.13.1"
      , microlens-mtl = H.callHackage "microlens-mtl" "0.2.0.3"
      , microlens-th = H.callHackage "microlens-th" "0.4.3.11"
      , mime-types = H.callHackage "mime-types" "0.1.1.0"
      , mmap = H.callHackage "mmap" "0.5.9"
      , mmorph = H.callHackage "mmorph" "1.2.0"
      , mockery = H.callHackage "mockery" "0.3.5"
      , monad-control = H.callHackage "monad-control" "1.0.3.1"
      , monad-par =
          H.callGit
            "https://github.com/locallycompact/monad-par"
            "4f5b44fc85095e08cc159e4fc54a7d78dc41eccf"
            (Some "monad-par/")
      , monad-par-extras = H.callHackage "monad-par-extras" "0.3.3"
      , monad-parallel = H.callHackage "monad-parallel" "0.8"
      , monad-peel =
          H.callGit
            "https://gitlab.rescue.horizon-haskell.net/hackage/monad-peel"
            "ba2b59bf74d10c3e3d460efa0009629e03e49726"
            (None H.Subdir)
      , monads-tf =
          H.callGit
            "https://gitlab.rescue.horizon-haskell.net/hackage/monads-tf"
            "136c1725fdf3db5be69dec9d4a43da6dcf6f3674"
            (None H.Subdir)
      , mono-traversable = H.callHackage "mono-traversable" "1.0.15.3"
      , mwc-random = H.callHackage "mwc-random" "0.15.0.2"
      , nanospec = H.callHackage "nanospec" "0.2.2"
      , nats = H.callHackage "nats" "1.1.2"
      , network = H.callHackage "network" "3.1.2.8"
      , network-bsd = H.callHackage "network-bsd" "2.8.1.0"
      , network-byte-order = H.callHackage "network-byte-order" "0.1.6"
      , network-run = H.callHackage "network-run" "0.2.4"
      , network-uri = H.callHackage "network-uri" "2.6.4.2"
      , nothunks = H.callHackage "nothunks" "0.1.4"
      , old-locale = H.callHackage "old-locale" "1.0.0.7"
      , old-time = H.callHackage "old-time" "1.1.0.3"
      , optional-args = H.callHackage "optional-args" "1.0.2"
      , options =
          H.callGit
            "https://gitlab.rescue.horizon-haskell.net/hackage/options"
            "6d98416737a3d67c1a7325b67b34ae2ac5ec2f44"
            (None H.Subdir)
      , optparse-applicative = H.callHackage "optparse-applicative" "0.17.0.0"
      , parallel = H.callHackage "parallel" "3.2.2.0"
      , parsec = H.callHackage "parsec" "3.1.16.1"
      , parsec-class = H.callHackage "parsec-class" "1.0.0.0"
      , parser-combinators = H.callHackage "parser-combinators" "1.3.0"
      , parsers = H.callHackage "parsers" "0.12.11"
      , path = H.callHackage "path" "0.9.2"
      , path-dhall-instance = H.callHackage "path-dhall-instance" "0.2.1.0"
      , path-io = H.callHackage "path-io" "1.8.0"
      , patience = H.callHackage "patience" "0.3"
      , pcre-light = H.callHackage "pcre-light" "0.4.1.0"
      , pem = H.callHackage "pem" "0.2.4"
      , pgp-wordlist =
          H.callGit
            "https://github.com/Topsii/pgp-wordlist/"
            "214304abc2b9b1213e6ea0f4bcc6f0b8033ada22"
            (None H.Subdir)
      , pretty-hex = H.callHackage "pretty-hex" "1.1"
      , pretty-show = H.callHackage "pretty-show" "1.10"
      , pretty-simple = H.callHackage "pretty-simple" "4.1.2.0"
      , prettyprinter = H.callHackage "prettyprinter" "1.7.1"
      , prettyprinter-ansi-terminal =
          H.callHackage "prettyprinter-ansi-terminal" "1.1.3"
      , primitive = H.callHackage "primitive" "0.8.0.0"
      , primitive-addr = H.callHackage "primitive-addr" "0.1.0.2"
      , process-extras = H.callHackage "process-extras" "0.7.4"
      , procex = H.callHackage "procex" "0.3.3"
      , profunctors = H.callHackage "profunctors" "5.6.2"
      , psqueues = H.callHackage "psqueues" "0.2.7.3"
      , pureMD5 = H.callHackage "pureMD5" "2.1.4"
      , quickcheck-classes = H.callHackage "quickcheck-classes" "0.6.5.0"
      , quickcheck-classes-base =
          H.callHackage "quickcheck-classes-base" "0.6.2.0"
      , quickcheck-instances = H.callHackage "quickcheck-instances" "0.3.29.1"
      , quickcheck-io = H.callHackage "quickcheck-io" "0.2.0"
      , quickcheck-unicode = H.callHackage "quickcheck-unicode" "1.0.1.0"
      , random = H.callHackage "random" "1.2.1.1"
      , random-shuffle = H.callHackage "random-shuffle" "0.0.4"
      , raw-strings-qq = H.callHackage "raw-strings-qq" "1.1"
      , rdtsc = H.callHackage "rdtsc" "1.3.0.1"
      , recv = H.callHackage "recv" "0.1.0"
      , reducers = H.callHackage "reducers" "3.12.4"
      , reflection = H.callHackage "reflection" "2.1.7"
      , regex-base = H.callHackage "regex-base" "0.94.0.2"
      , regex-posix = H.callHackage "regex-posix" "0.96.0.1"
      , regex-tdfa = H.callHackage "regex-tdfa" "1.3.2"
      , repline = H.callHackage "repline" "0.4.2.0"
      , rere =
          H.callGit
            "https://github.com/locallycompact/rere"
            "f62a29b9ca960877cf594f112be3955011824cc9"
            (None H.Subdir)
      , resourcet = H.callHackage "resourcet" "1.3.0"
      , safe = H.callHackage "safe" "0.3.19"
      , safe-coloured-text = H.callHackage "safe-coloured-text" "0.2.0.1"
      , safe-coloured-text-layout =
          H.callHackage "safe-coloured-text-layout" "0.0.0.0"
      , safe-coloured-text-terminfo =
          H.callHackage "safe-coloured-text-terminfo" "0.1.0.0"
      , safe-exceptions = H.callHackage "safe-exceptions" "0.1.7.3"
      , scientific = H.callHackage "scientific" "0.3.7.0"
      , semialign = H.callHackage "semialign" "1.3"
      , semigroupoids = H.callHackage "semigroupoids" "6.0.0.1"
      , semigroups = H.callHackage "semigroups" "0.20"
      , semirings = H.callHackage "semirings" "0.6"
      , serialise = H.callHackage "serialise" "0.2.6.0"
      , setenv = H.callHackage "setenv" "0.1.1.3"
      , silently = H.callHackage "silently" "1.2.5.3"
      , simple-reflect = H.callHackage "simple-reflect" "0.3.3"
      , simple-sendfile = H.callHackage "simple-sendfile" "0.2.30"
      , smallcheck = H.callHackage "smallcheck" "1.2.1"
      , socks = H.callHackage "socks" "0.6.1"
      , some = H.callHackage "some" "1.0.5"
      , special-values = H.callHackage "special-values" "0.1.0.0"
      , split = H.callHackage "split" "0.2.3.5"
      , splitmix = H.callHackage "splitmix" "0.1.0.4"
      , spoon = H.callHackage "spoon" "0.3.1"
      , storable-record = H.callHackage "storable-record" "0.0.7"
      , storable-tuple = H.callHackage "storable-tuple" "0.1"
      , store = H.callHackage "store" "0.7.16"
      , store-core = H.callHackage "store-core" "0.4.4.4"
      , streaming-commons = H.callHackage "streaming-commons" "0.2.2.5"
      , strict = H.callHackage "strict" "0.5"
      , string-qq = H.callHackage "string-qq" "0.0.4"
      , stringbuilder = H.callHackage "stringbuilder" "0.5.1"
      , syb = H.callHackage "syb" "0.7.2.3"
      , sydtest = H.callHackage "sydtest" "0.13.0.4"
      , sydtest-discover = H.callHackage "sydtest-discover" "0.0.0.2"
      , system-filepath = H.callHackage "system-filepath" "0.4.14"
      , tagged = H.callHackage "tagged" "0.8.7"
      , tar = H.callHackage "tar" "0.5.1.1"
      , tasty = H.callHackage "tasty" "1.4.3"
      , tasty-bench = H.callHackage "tasty-bench" "0.3.3"
      , tasty-expected-failure = H.callHackage "tasty-expected-failure" "0.12.3"
      , tasty-golden = H.callHackage "tasty-golden" "2.3.5"
      , tasty-hedgehog = H.callHackage "tasty-hedgehog" "1.4.0.1"
      , tasty-hunit = H.callHackage "tasty-hunit" "0.10.0.3"
      , tasty-inspection-testing =
          H.callHackage "tasty-inspection-testing" "0.2"
      , tasty-kat = H.callHackage "tasty-kat" "0.0.3"
      , tasty-quickcheck = H.callHackage "tasty-quickcheck" "0.10.2"
      , tasty-silver = H.callHackage "tasty-silver" "3.3.1.1"
      , tasty-smallcheck = H.callHackage "tasty-smallcheck" "0.8.2"
      , tasty-th = H.callHackage "tasty-th" "0.1.7"
      , temporary = H.callHackage "temporary" "1.3"
      , terminal-size = H.callHackage "terminal-size" "0.3.4"
      , test-framework = H.callHackage "test-framework" "0.8.2.0"
      , test-framework-hunit = H.callHackage "test-framework-hunit" "0.3.0.2"
      , test-framework-quickcheck2 =
          H.callHackage "test-framework-quickcheck2" "0.3.0.5"
      , test-framework-th = H.callHackage "test-framework-th" "0.2.4"
      , text-manipulate = H.callHackage "text-manipulate" "0.3.1.0"
      , text-metrics = H.callHackage "text-metrics" "0.3.2"
      , text-short = H.callHackage "text-short" "0.1.5"
      , text-zipper = H.callHackage "text-zipper" "0.13"
      , tf-random = H.callHackage "tf-random" "0.5"
      , th-abstraction = H.callHackage "th-abstraction" "0.5.0.0"
      , th-compat = H.callHackage "th-compat" "0.1.4"
      , th-expand-syns = H.callHackage "th-expand-syns" "0.4.11.0"
      , th-lift = H.callHackage "th-lift" "0.8.3"
      , th-lift-instances = H.callHackage "th-lift-instances" "0.1.20"
      , th-orphans = H.callHackage "th-orphans" "0.13.14"
      , th-reify-many = H.callHackage "th-reify-many" "0.1.10"
      , th-utilities = H.callHackage "th-utilities" "0.2.5.0"
      , these = H.callHackage "these" "1.2"
      , time-compat = H.callHackage "time-compat" "1.9.6.1"
      , time-manager = H.callHackage "time-manager" "0.0.0"
      , tls = H.callHackage "tls" "1.6.0"
      , tls-session-manager = H.callHackage "tls-session-manager" "0.0.4"
      , transformers-base = H.callHackage "transformers-base" "0.4.6"
      , transformers-compat = H.callHackage "transformers-compat" "0.7.2"
      , tree-diff = H.callHackage "tree-diff" "0.3.0.1"
      , trifecta = H.callHackage "trifecta" "2.1.2"
      , turtle = H.callHackage "turtle" "1.6.1"
      , type-equality = H.callHackage "type-equality" "1"
      , typed-process = H.callHackage "typed-process" "0.2.11.0"
      , unbounded-delays = H.callHackage "unbounded-delays" "0.1.1.1"
      , uniplate = H.callHackage "uniplate" "1.6.13"
      , universe-base = H.callHackage "universe-base" "1.1.3.1"
      , unix-compat = H.callHackage "unix-compat" "0.7"
      , unix-time = H.callHackage "unix-time" "0.4.9"
      , unliftio = H.callHackage "unliftio" "0.2.24.0"
      , unliftio-core = H.callHackage "unliftio-core" "0.2.1.0"
      , unordered-containers = H.callHackage "unordered-containers" "0.2.19.1"
      , uri-encode = H.callHackage "uri-encode" "1.5.0.7"
      , utf8-string = H.callHackage "utf8-string" "1.0.2"
      , utility-ht = H.callHackage "utility-ht" "0.0.16"
      , uuid-types = H.callHackage "uuid-types" "1.0.5"
      , validity = H.callHackage "validity" "0.12.0.1"
      , validity-aeson = H.callHackage "validity-aeson" "0.2.0.5"
      , validity-bytestring = H.callHackage "validity-bytestring" "0.4.1.1"
      , validity-containers = H.callHackage "validity-containers" "0.5.0.4"
      , validity-scientific = H.callHackage "validity-scientific" "0.2.0.3"
      , validity-text = H.callHackage "validity-text" "0.3.1.3"
      , validity-unordered-containers =
          H.callHackage "validity-unordered-containers" "0.2.0.3"
      , validity-vector = H.callHackage "validity-vector" "0.2.0.3"
      , vault = H.callHackage "vault" "0.3.1.5"
      , vec = H.callHackage "vec" "0.5"
      , vector = H.callHackage "vector" "0.13.0.0"
      , vector-algorithms = H.callHackage "vector-algorithms" "0.9.0.1"
      , vector-binary-instances =
          H.callHackage "vector-binary-instances" "0.2.5.2"
      , vector-stream = H.callHackage "vector-stream" "0.1.0.0"
      , vector-th-unbox = H.callHackage "vector-th-unbox" "0.2.2"
      , void = H.callHackage "void" "0.7.3"
      , vty = H.callHackage "vty" "5.38"
      , wai = H.callHackage "wai" "3.2.3"
      , wai-conduit = H.callHackage "wai-conduit" "3.0.0.4"
      , wai-logger = H.callHackage "wai-logger" "2.4.0"
      , warp = H.callHackage "warp" "3.3.25"
      , warp-tls = H.callHackage "warp-tls" "3.3.6"
      , weigh =
          H.callGit
            "https://github.com/locallycompact/weigh/"
            "601a661542ae0846506642d0a10080e7b28f0c4a"
            (None H.Subdir)
      , witherable = H.callHackage "witherable" "0.4.2"
      , wl-pprint-annotated = H.callHackage "wl-pprint-annotated" "0.1.0.1"
      , word-wrap = H.callHackage "word-wrap" "0.5"
      , word8 = H.callHackage "word8" "0.1.3"
      , x509 = H.callHackage "x509" "1.7.7"
      , x509-store = H.callHackage "x509-store" "1.6.9"
      , x509-system = H.callHackage "x509-system" "1.6.7"
      , x509-validation = H.callHackage "x509-validation" "1.6.12"
      , xml = H.callHackage "xml" "1.3.14"
      , yaml = H.callHackage "yaml" "0.11.11.0"
      , zlib = H.callHackage "zlib" "0.6.3.0"
      }

in  H.HorizonExport.MakePackageSet
      { packageSetFile = "initial-packages.nix"
      , packagesDir = "pkgs/"
      , packageSet = { compiler = "ghc-9.7", packages = toMap packages }
      }
