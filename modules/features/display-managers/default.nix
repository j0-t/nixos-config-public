{lib, ...}: {
  options.displayManagerModules = lib.mkOption {
    type = lib.types.attrsOf lib.types.deferredModule;
    default = {};
  };
}
