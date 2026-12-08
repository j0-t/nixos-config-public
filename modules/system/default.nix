{
  config,
  lib,
  ...
}: {
  options.systemModules = lib.mkOption {
    type = lib.types.attrsOf lib.types.deferredModule;
    default = {};
  };

  config.flake.nixosModules.system = {
    imports = builtins.attrValues config.systemModules;
  };
}
