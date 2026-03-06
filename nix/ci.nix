local: {

  imports = [
    local.inputs.gitlab-ci.flakeModule
  ];

  perSystem = { system, ... }: {
    gitlab.ci = {
      enable = system == local.config.horizon.systems.ci.host;
      imports = [
        local.inputs.gitlab-ci.modules.gitlab-ci.omnix
        local.inputs.gitlab-ci.modules.gitlab-ci.cachix
        local.inputs.gitlab-ci.modules.gitlab-ci.flake
      ];

      omnix = {
        enable = true;
        systems = local.config.horizon.systems.ci.targets;
      };

      cachix = {
        enable = true;
        cache = "horizon";
        systems = local.config.horizon.systems.ci.targets;
      };

      flake.enable = true;

      jobs.horizon-gen-nix = {
        stage = "validate";
        script = [
          "nix run git+https://gitlab.horizon-haskell.net/haskell/horizon-gen-nix?ref=refs/tags/0.14.0"
          "git diff --exit-code"
        ];
      };
    };
  };

}
