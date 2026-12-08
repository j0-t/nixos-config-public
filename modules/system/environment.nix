_: {
  systemModules.environment = {lib, ...}: {
    environment.sessionVariables = {
      # XDG Base Directory specification.
      XDG_CONFIG_HOME = lib.mkDefault "$HOME/.config";
      XDG_CACHE_HOME = lib.mkDefault "$HOME/.cache";
      XDG_DATA_HOME = lib.mkDefault "$HOME/.local/share";
      XDG_STATE_HOME = lib.mkDefault "$HOME/.local/state";
    };
  };
}
