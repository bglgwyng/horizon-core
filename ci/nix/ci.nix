{ inputs, config, ... }: {
  imports = [ inputs.horizon-flake-parts.modules.flake.horizon-ci ];
  horizon.ci.enable = true;

  perSystem =
    { system, ... }:
    {
      gitlab.ci.modules = [
        {
          stages = [ "validate" ];

          jobs.horizon-gen-nix = {
            stage = "validate";
            script = [
              "nix run git+https://gitlab.horizon-haskell.net/haskell/horizon-gen-nix?ref=refs/tags/0.14.0"
              "git diff --exit-code"
            ];
          };
        }
      ];
    };
}
