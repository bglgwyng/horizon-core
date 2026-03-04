local: {

  imports = [
    local.inputs.gitlab-ci-omnix.flakeModule
  ];

  perSystem = { system, ... }: {
    gitlab.ci.omnix = {
      enable = system == local.config.horizon.systems.ci.host;
      cachix = "horizon";
      systems = local.config.horizon.systems.ci.targets;
    };
  };

}
