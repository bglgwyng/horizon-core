local: {

  imports = [
    local.inputs.horizon-supported-systems.flakeModule
  ];

  systems = local.config.horizon.systems.supported;

}
