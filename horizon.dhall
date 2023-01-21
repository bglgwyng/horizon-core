let H =
      https://gitlab.homotopic.tech/horizon/horizon-spec/-/raw/0.5/dhall/package.dhall
        sha256:b992d5921e5371bc80b0e7c299704d53bc52e210875d717b550e77da66821c12

let callGitCabal
    : H.Subdir → H.HaskellPackage.Type
    = λ(subdir : H.Subdir) →
        H.callGit
          "https://gitlab.haskell.org/ghc/packages/Cabal"
          "fff7a9819a530a7cbb29dad924313b3c15a4f4be"
          (Some subdir)

let callGitHappy
    : Optional H.Subdir → H.HaskellPackage.Type
    = λ(subdir : Optional H.Subdir) →
        H.callGit
          "https://github.com/locallycompact/happy/"
          "af7454d189d1835ec97abd26026453ba23365fac"
          subdir

let stage0Modifiers =
      H.Modifiers::{
      , doCheck = False
      , doJailbreak = True
      , enableProfiling = True
      , includeBenchmarks = False
      , includeTests = False
      }

let stage1Modifiers =
      H.Modifiers::{
      , doCheck = True
      , doJailbreak = False
      , enableProfiling = True
      , includeBenchmarks = False
      , includeTests = True
      }

let stage0Packages =
      { Cabal = callGitCabal "Cabal"
      , Cabal-QuickCheck = callGitCabal "Cabal-QuickCheck"
      , Cabal-described = callGitCabal "Cabal-described"
      , Cabal-syntax = callGitCabal "Cabal-syntax"
      , Cabal-tree-diff = callGitCabal "Cabal-tree-diff"
      , ChasingBottoms = H.callHackage "ChasingBottoms" "1.3.1.12"
      , Diff = H.callHackage "Diff" "0.4.1"
      , Glob = H.callHackage "Glob" "0.10.2"
      , HUnit = H.callHackage "HUnit" "1.6.2.0"
      , ListLike = H.callHackage "ListLike" "4.7.7"
      , MonadRandom = H.callHackage "MonadRandom" "0.6"
      , PSQueue = H.callHackage "PSQueue" "1.1.1"
      , OneTuple = H.callHackage "OneTuple" "0.3.1"
      , QuickCheck = H.callHackage "QuickCheck" "2.14.2"
      , SHA = H.callHackage "SHA" "1.6.4.4"
      , StateVar = H.callHackage "StateVar" "1.2.2"
      , abstract-deque = H.callHackage "abstract-deque" "0.3"
      , abstract-par = H.callHackage "abstract-par" "0.3.3"
      , adjunctions = H.callHackage "adjunctions" "4.4.2"
      , aeson-pretty = H.callHackage "aeson-pretty" "0.8.9"
      , aeson = H.callHackage "aeson" "2.1.0.0"
      , ansi-terminal = H.callHackage "ansi-terminal" "0.11.3"
      , ansi-wl-pprint = H.callHackage "ansi-wl-pprint" "0.6.9"
      , appar = H.callHackage "appar" "0.1.8"
      , asn1-encoding = H.callHackage "asn1-encoding" "0.9.6"
      , asn1-parse = H.callHackage "asn1-parse" "0.9.5"
      , asn1-types = H.callHackage "asn1-types" "0.3.4"
      , assoc = H.callHackage "assoc" "1.0.2"
      , async = H.callHackage "async" "2.2.4"
      , atomic-primops = H.callHackage "atomic-primops" "0.8.4"
      , atomic-write = H.callHackage "atomic-write" "0.2.0.7"
      , attoparsec = H.callHackage "attoparsec" "0.14.4"
      , autodocodec = H.callHackage "autodocodec" "0.2.0.2"
      , autodocodec-schema = H.callHackage "autodocodec-schema" "0.1.0.3"
      , autodocodec-yaml = H.callHackage "autodocodec-yaml" "0.2.0.3"
      , auto-update = H.callHackage "auto-update" "0.1.6"
      , barbies = H.callHackage "barbies" "2.0.3.1"
      , base-compat = H.callHackage "base-compat" "0.12.2"
      , base-compat-batteries = H.callHackage "base-compat-batteries" "0.12.2"
      , base-orphans = H.callHackage "base-orphans" "0.8.7"
      , base16-bytestring = H.callHackage "base16-bytestring" "1.0.2.0"
      , base64-bytestring = H.callHackage "base64-bytestring" "1.2.1.0"
      , basement = H.callHackage "basement" "0.0.15"
      , bifunctors = H.callHackage "bifunctors" "5.5.14"
      , bimap = H.callHackage "bimap" "0.5.0"
      , bitvec = H.callHackage "bitvec" "1.1.3.0"
      , blaze-builder = H.callHackage "blaze-builder" "0.4.2.2"
      , blaze-html = H.callHackage "blaze-html" "0.9.1.2"
      , blaze-markup = H.callHackage "blaze-markup" "0.8.2.8"
      , boring = H.callHackage "boring" "0.2"
      , brick =
          H.callGit
            "https://github.com/locallycompact/brick"
            "0c0988f62e5e2ad6a3b3bd5ca005ec7d281c12a7"
            (None H.Subdir)
      , byteable = H.callHackage "byteable" "0.1.1"
      , byteorder = H.callHackage "byteorder" "1.0.4"
      , bytestring-builder = H.callHackage "bytestring-builder" "0.10.8.2.0"
      , cabal2nix =
          H.callGit
            "https://github.com/NixOS/cabal2nix"
            "8e97f51e4bd4e5b9ff79391aa599ed8547771954"
            (Some "cabal2nix")
      , cabal-doctest = H.callHackage "cabal-doctest" "1.0.9"
      , call-stack = H.callHackage "call-stack" "0.4.0"
      , case-insensitive = H.callHackage "case-insensitive" "1.2.1.0"
      , cborg = H.callHackage "cborg" "0.2.8.0"
      , cborg-json = H.callHackage "cborg-json" "0.2.5.0"
      , cereal-vector = H.callHackage "cereal-vector" "0.2.0.1"
      , cereal = H.callHackage "cereal" "0.5.8.3"
      , charset = H.callHackage "charset" "0.3.9"
      , clock = H.callHackage "clock" "0.8.3"
      , cmdargs = H.callHackage "cmdargs" "0.10.21"
      , code-page = H.callHackage "code-page" "0.2.1"
      , colour = H.callHackage "colour" "2.3.6"
      , comonad = H.callHackage "comonad" "5.0.8"
      , concurrent-output = H.callHackage "concurrent-output" "1.10.16"
      , conduit-extra = H.callHackage "conduit-extra" "1.3.6"
      , conduit = H.callHackage "conduit" "1.3.4.2"
      , config-ini = H.callHackage "config-ini" "0.2.5.0"
      , connection = H.callHackage "connection" "0.3.1"
      , constraints = H.callHackage "constraints" "0.13.4"
      , contravariant = H.callHackage "contravariant" "1.5.5"
      , cookie = H.callHackage "cookie" "0.4.5"
      , cryptohash-sha256 = H.callHackage "cryptohash-sha256" "0.11.102.1"
      , cryptohash = H.callHackage "cryptohash" "0.11.9"
      , cryptonite = H.callHackage "cryptonite" "0.30"
      , data-clist = H.callHackage "data-clist" "0.2"
      , data-default-class = H.callHackage "data-default-class" "0.1.2.0"
      , data-default-instances-containers =
          H.callHackage "data-default-instances-containers" "0.0.1"
      , data-default-instances-dlist =
          H.callHackage "data-default-instances-dlist" "0.0.1"
      , data-default-instances-old-locale =
          H.callHackage "data-default-instances-old-locale" "0.0.1"
      , data-default = H.callHackage "data-default" "0.7.1.1"
      , data-fix = H.callHackage "data-fix" "0.3.2"
      , dec = H.callHackage "dec" "0.0.5"
      , derp = H.callHackage "derp" "0.1.6"
      , dhall = H.callHackage "dhall" "1.41.2"
      , distribution-nixpkgs = H.callHackage "distribution-nixpkgs" "1.7.0"
      , distributive = H.callHackage "distributive" "0.6.2.1"
      , dlist = H.callHackage "dlist" "1.0"
      , dotgen = H.callHackage "dotgen" "0.4.3"
      , either = H.callHackage "either" "5.0.2"
      , envparse = H.callHackage "envparse" "0.5.0"
      , erf = H.callHackage "erf" "2.0.0.0"
      , extensible-exceptions = H.callHackage "extensible-exceptions" "0.1.1.4"
      , extra = H.callHackage "extra" "1.7.12"
      , fail = H.callHackage "fail" "4.9.0.0"
      , fingertree = H.callHackage "fingertree" "0.1.5.0"
      , fingertree-psqueue =
          H.callGit
            "https://gitlab.homotopic.tech/horizon/adopted/fingertree-psqueue"
            "d466b18e18d706dc1373ed2894c1e20ea2826329"
            (None Text)
      , fin = H.callHackage "fin" "0.2.1"
      , first-class-families = H.callHackage "first-class-families" "0.8.0.1"
      , fmlist = H.callHackage "fmlist" "0.9.4"
      , foldl = H.callHackage "foldl" "1.4.12"
      , foundation =
          H.callGit
            "https://github.com/Topsii/foundation"
            "d3136f4bb8b69e273535352620e53f2196941b35"
            (Some "foundation")
      , free = H.callHackage "free" "5.1.9"
      , generic-deriving = H.callHackage "generic-deriving" "1.14.2"
      , generically = H.callHackage "generically" "0.1"
      , genvalidity = H.callHackage "genvalidity" "1.1.0.0"
      , ghc-byteorder = H.callHackage "ghc-byteorder" "4.11.0.0.10"
      , ghc-paths = H.callHackage "ghc-paths" "0.1.0.12"
      , hackage-db = H.callHackage "hackage-db" "2.1.2"
      , half = H.callHackage "half" "0.3.1"
      , haskell-lexer = H.callHackage "haskell-lexer" "1.1"
      , happy-backend-glr = callGitHappy (Some "packages/backend-glr")
      , happy-backend-lalr = callGitHappy (Some "packages/backend-lalr")
      , happy-codegen-common = callGitHappy (Some "packages/codegen-common")
      , happy-frontend = callGitHappy (Some "packages/frontend")
      , happy-grammar = callGitHappy (Some "packages/grammar")
      , happy-tabular = callGitHappy (Some "packages/tabular")
      , happy = callGitHappy (None H.Subdir)
      , hashable = H.callHackage "hashable" "1.4.1.0"
      , hashmap = H.callHackage "hashmap" "1.3.3"
      , hopenssl = H.callHackage "hopenssl" "2.2.4"
      , hostname = H.callHackage "hostname" "1.0"
      , hourglass = H.callHackage "hourglass" "0.2.12"
      , hpack = H.callHackage "hpack" "0.35.0"
      , http-client-tls = H.callHackage "http-client-tls" "0.3.6.1"
      , http-client = H.callHackage "http-client" "0.7.13.1"
      , http-conduit = H.callHackage "http-conduit" "2.3.8"
      , http-types = H.callHackage "http-types" "0.12.3"
      , ieee754 = H.callHackage "ieee754" "0.8.0"
      , indexed-traversable = H.callHackage "indexed-traversable" "0.1.2"
      , indexed-traversable-instances =
          H.callHackage "indexed-traversable-instances" "0.1.1.1"
      , infer-license = H.callHackage "infer-license" "0.2.0"
      , ini = H.callHackage "ini" "0.4.2"
      , inspection-testing = H.callHackage "inspection-testing" "0.5.0.1"
      , integer-logarithms = H.callHackage "integer-logarithms" "1.0.3.1"
      , invariant = H.callHackage "invariant" "0.6"
      , iproute = H.callHackage "iproute" "1.7.12"
      , kan-extensions = H.callHackage "kan-extensions" "5.2.5"
      , language-haskell-extract =
          H.callGit
            "https://github.com/chessai/template-helper"
            "f654f1e7ef47c591bb5ea23f1234289f99d09d05"
            (None Text)
      , language-nix = H.callHackage "language-nix" "2.2.0"
      , lens-aeson = H.callHackage "lens-aeson" "1.2.2"
      , lens-family-core = H.callHackage "lens-family-core" "2.1.2"
      , lens = H.callHackage "lens" "5.2"
      , libxml = H.callHackage "libxml" "0.1.1"
      , libyaml = H.callHackage "libyaml" "0.1.2"
      , lifted-async = H.callHackage "lifted-async" "0.10.2.1"
      , lifted-base = H.callHackage "lifted-base" "0.2.3.12"
      , logict = H.callHackage "logict" "0.8.0.0"
      , logging-facade = H.callHackage "logging-facade" "0.3.1"
      , managed = H.callHackage "managed" "1.0.9"
      , megaparsec = H.callHackage "megaparsec" "9.2.2"
      , math-functions = H.callHackage "math-functions" "0.3.4.2"
      , memory = H.callHackage "memory" "0.18.0"
      , mersenne-random = H.callHackage "mersenne-random" "1.0.0.1"
      , microlens-mtl = H.callHackage "microlens-mtl" "0.2.0.2"
      , microlens-th = H.callHackage "microlens-th" "0.4.3.10"
      , microlens = H.callHackage "microlens" "0.4.13.0"
      , mime-types = H.callHackage "mime-types" "0.1.1.0"
      , mmorph = H.callHackage "mmorph" "1.2.0"
      , mockery = H.callHackage "mockery" "0.3.5"
      , monad-control = H.callHackage "monad-control" "1.0.3.1"
      , monad-parallel = H.callHackage "monad-parallel" "0.8"
      , monad-par-extras = H.callHackage "monad-par-extras" "0.3.3"
      , monad-par =
          H.callGit
            "https://github.com/locallycompact/monad-par"
            "4f5b44fc85095e08cc159e4fc54a7d78dc41eccf"
            (Some "monad-par")
      , mono-traversable = H.callHackage "mono-traversable" "1.0.15.3"
      , mwc-random = H.callHackage "mwc-random" "0.15.0.2"
      , nanospec = H.callHackage "nanospec" "0.2.2"
      , nats = H.callHackage "nats" "1.1.2"
      , network-uri = H.callHackage "network-uri" "2.6.4.1"
      , network = H.callHackage "network" "3.1.2.7"
      , nothunks = H.callHackage "nothunks" "0.1.3"
      , old-locale = H.callHackage "old-locale" "1.0.0.7"
      , old-time = H.callHackage "old-time" "1.1.0.3"
      , optional-args = H.callHackage "optional-args" "1.0.2"
      , optparse-applicative = H.callHackage "optparse-applicative" "0.17.0.0"
      , parallel = H.callHackage "parallel" "3.2.2.0"
      , parsec-class = H.callHackage "parsec-class" "1.0.0.0"
      , parsec = H.callHackage "parsec" "3.1.15.1"
      , parsers = H.callHackage "parsers" "0.12.11"
      , parser-combinators = H.callHackage "parser-combinators" "1.3.0"
      , path-dhall-instance = H.callHackage "path-dhall-instance" "0.2.1.0"
      , path-io = H.callHackage "path-io" "1.7.0"
      , path = H.callHackage "path" "0.9.2"
      , patience = H.callHackage "patience" "0.3"
      , pcre-light = H.callHackage "pcre-light" "0.4.1.0"
      , pem = H.callHackage "pem" "0.2.4"
      , pgp-wordlist =
          H.callGit
            "https://github.com/Topsii/pgp-wordlist"
            "214304abc2b9b1213e6ea0f4bcc6f0b8033ada22"
            (None H.Subdir)
      , pretty-show = H.callHackage "pretty-show" "1.10"
      , pretty-simple = H.callHackage "pretty-simple" "4.1.1.0"
      , prettyprinter-ansi-terminal =
          H.callHackage "prettyprinter-ansi-terminal" "1.1.3"
      , prettyprinter = H.callHackage "prettyprinter" "1.7.1"
      , primitive-addr = H.callHackage "primitive-addr" "0.1.0.2"
      , primitive = H.callHackage "primitive" "0.7.4.0"
      , process-extras = H.callHackage "process-extras" "0.7.4"
      , procex = H.callHackage "procex" "0.3.3"
      , profunctors = H.callHackage "profunctors" "5.6.2"
      , psqueues = H.callHackage "psqueues" "0.2.7.3"
      , quickcheck-io = H.callHackage "quickcheck-io" "0.2.0"
      , random-shuffle = H.callHackage "random-shuffle" "0.0.4"
      , random = H.callHackage "random" "1.2.1.1"
      , raw-strings-qq = H.callHackage "raw-strings-qq" "1.1"
      , rdtsc = H.callHackage "rdtsc" "1.3.0.1"
      , reducers = H.callHackage "reducers" "3.12.4"
      , reflection = H.callHackage "reflection" "2.1.6"
      , regex-base = H.callHackage "regex-base" "0.94.0.2"
      , regex-posix = H.callHackage "regex-posix" "0.96.0.1"
      , regex-tdfa = H.callHackage "regex-tdfa" "1.3.2"
      , repline = H.callHackage "repline" "0.4.2.0"
      , rere = H.callHackage "rere" "0.2"
      , resourcet = H.callHackage "resourcet" "1.3.0"
      , safe-coloured-text-layout =
          H.callHackage "safe-coloured-text-layout" "0.0.0.0"
      , safe-coloured-text-terminfo =
          H.callHackage "safe-coloured-text-terminfo" "0.1.0.0"
      , safe-coloured-text = H.callHackage "safe-coloured-text" "0.2.0.1"
      , safe-exceptions = H.callHackage "safe-exceptions" "0.1.7.3"
      , safe = H.callHackage "safe" "0.3.19"
      , scientific = H.callHackage "scientific" "0.3.7.0"
      , semialign = H.callHackage "semialign" "1.2.0.1"
      , semigroups = H.callHackage "semigroups" "0.20"
      , semigroupoids = H.callHackage "semigroupoids" "5.3.7"
      , semirings = H.callHackage "semirings" "0.6"
      , serialise = H.callHackage "serialise" "0.2.6.0"
      , setenv = H.callHackage "setenv" "0.1.1.3"
      , silently = H.callHackage "silently" "1.2.5.3"
      , simple-reflect = H.callHackage "simple-reflect" "0.3.3"
      , socks = H.callHackage "socks" "0.6.1"
      , some = H.callHackage "some" "1.0.4"
      , special-values = H.callHackage "special-values" "0.1.0.0"
      , split = H.callHackage "split" "0.2.3.3"
      , splitmix = H.callHackage "splitmix" "0.1.0.4"
      , spoon = H.callHackage "spoon" "0.3.1"
      , streaming-commons = H.callHackage "streaming-commons" "0.2.2.4"
      , strict = H.callHackage "strict" "0.4.0.1"
      , string-qq = H.callHackage "string-qq" "0.0.4"
      , stringbuilder = H.callHackage "stringbuilder" "0.5.1"
      , syb = H.callHackage "syb" "0.7.2.1"
      , sydtest =
          H.callGit
            "https://github.com/locallycompact/sydtest"
            "01c7d35b822c66a68e4d2ba5594858afbcc1cbf0"
            (Some "sydtest")
      , sydtest-discover = H.callHackage "sydtest-discover" "0.0.0.2"
      , system-filepath = H.callHackage "system-filepath" "0.4.14"
      , tagged = H.callHackage "tagged" "0.8.6.1"
      , tar =
          H.callGit
            "https://github.com/locallycompact/tar"
            "107c0b78524acfd0e77e767b83073492008bea0c"
            (None Text)
      , tasty = H.callHackage "tasty" "1.4.3"
      , tasty-quickcheck = H.callHackage "tasty-quickcheck" "0.10.2"
      , temporary = H.callHackage "temporary" "1.3"
      , terminal-size = H.callHackage "terminal-size" "0.3.3"
      , text-manipulate = H.callHackage "text-manipulate" "0.3.1.0"
      , text-metrics = H.callHackage "text-metrics" "0.3.2"
      , text-short = H.callHackage "text-short" "0.1.5"
      , text-zipper = H.callHackage "text-zipper" "0.12"
      , tf-random = H.callHackage "tf-random" "0.5"
      , th-abstraction = H.callHackage "th-abstraction" "0.4.5.0"
      , th-compat = H.callHackage "th-compat" "0.1.4"
      , th-expand-syns = H.callHackage "th-expand-syns" "0.4.10.0"
      , th-lift-instances = H.callHackage "th-lift-instances" "0.1.20"
      , th-lift = H.callHackage "th-lift" "0.8.2"
      , th-reify-many = H.callHackage "th-reify-many" "0.1.10"
      , th-orphans = H.callHackage "th-orphans" "0.13.14"
      , th-utilities = H.callHackage "th-utilities" "0.2.5.0"
      , these = H.callHackage "these" "1.1.1.1"
      , time-compat = H.callHackage "time-compat" "1.9.6.1"
      , tls-session-manager = H.callHackage "tls-session-manager" "0.0.4"
      , tls = H.callHackage "tls" "1.6.0"
      , transformers-base = H.callHackage "transformers-base" "0.4.6"
      , transformers-compat = H.callHackage "transformers-compat" "0.7.2"
      , tree-diff = H.callHackage "tree-diff" "0.2.2"
      , trifecta = H.callHackage "trifecta" "2.1.2"
      , turtle =
          H.callGit
            "https://github.com/locallycompact/turtle"
            "9d3e12d1d235c05bc262ace0f9e68c45f5c0ab13"
            (None H.Subdir)
      , type-equality = H.callHackage "type-equality" "1"
      , typed-process = H.callHackage "typed-process" "0.2.10.1"
      , unbounded-delays = H.callHackage "unbounded-delays" "0.1.1.1"
      , unix-compat =
          H.callGit
            "https://github.com/mitchellwrosen/fork--unix-compat"
            "f28060acd449643d267954647c1bb7c748c35fa9"
            (None H.Subdir)
      , unordered-containers = H.callHackage "unordered-containers" "0.2.19.1"
      , universe-base = H.callHackage "universe-base" "1.1.3"
      , unliftio-core = H.callHackage "unliftio-core" "0.2.0.1"
      , unliftio = H.callHackage "unliftio" "0.2.23.0"
      , uri-encode = H.callHackage "uri-encode" "1.5.0.7"
      , utf8-string = H.callHackage "utf8-string" "1.0.2"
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
      , vec = H.callHackage "vec" "0.4.1"
      , vector-algorithms = H.callHackage "vector-algorithms" "0.9.0.1"
      , vector-binary-instances =
          H.callHackage "vector-binary-instances" "0.2.5.2"
      , vector-stream = H.callHackage "vector-stream" "0.1.0.0"
      , vector-th-unbox = H.callHackage "vector-th-unbox" "0.2.2"
      , vector = H.callHackage "vector" "0.13.0.0"
      , void = H.callHackage "void" "0.7.3"
      , vty =
          H.callGit
            "https://github.com/locallycompact/vty"
            "aab852a27e4f581d6f32d62e9920792573358d80"
            (None H.Subdir)
      , wai = H.callHackage "wai" "3.2.3"
      , wai-conduit = H.callHackage "wai-conduit" "3.0.0.4"
      , witherable = H.callHackage "witherable" "0.4.2"
      , wl-pprint-annotated = H.callHackage "wl-pprint-annotated" "0.1.0.1"
      , word-wrap = H.callHackage "word-wrap" "0.5"
      , x509-store = H.callHackage "x509-store" "1.6.9"
      , x509-system = H.callHackage "x509-system" "1.6.7"
      , x509-validation = H.callHackage "x509-validation" "1.6.12"
      , x509 = H.callHackage "x509" "1.7.7"
      , xml = H.callHackage "xml" "1.3.14"
      , yaml = H.callHackage "yaml" "0.11.8.0"
      , zlib = H.callHackage "zlib" "0.6.3.0"
      }

let stage1Packages =
      { horizon-gen-nix = H.callHackage "horizon-gen-nix" "0.5"
      , horizon-spec = H.callHackage "horizon-spec" "0.5"
      }

let corePackageList =
        H.modPackageList stage0Modifiers (toMap stage0Packages)
      # H.modPackageList stage1Modifiers (toMap stage1Packages)

in  H.HorizonExport.MakePackageSet
      { packagesDir = "pkgs"
      , packageSetFile = "initial-packages.nix"
      , packageSet = { compiler = "UNUSED_FIELD", packages = corePackageList }
      }
