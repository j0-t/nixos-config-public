{
  config,
  lib,
  ...
}: {
  options.desktopModules = lib.mkOption {
    type = lib.types.attrsOf lib.types.deferredModule;
    default = {};
  };

  config.flake.nixosModules.desktops = {
    imports = builtins.attrValues config.desktopModules;
  };
}
