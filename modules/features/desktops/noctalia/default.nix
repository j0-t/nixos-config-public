{
  config,
  lib,
  ...
}: {
  options.noctaliaModules = lib.mkOption {
    type = lib.types.attrsOf lib.types.deferredModule;
    default = {};
  };

  config.desktopModules.noctalia = {
    imports = builtins.attrValues config.noctaliaModules;
  };
}
