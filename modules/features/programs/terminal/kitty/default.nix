{
  self,
  inputs,
  ...
}: {
  programModules.terminal.kitty = {
    config,
    lib,
    pkgs,
    ...
  }: {
    config = lib.mkIf config.features.programs.terminal.kitty.enable {
      environment.systemPackages = [
        self.packages.${pkgs.stdenv.hostPlatform.system}.myKitty
      ];
    };
  };

  perSystem = {pkgs, ...}: {
    packages.myKitty = inputs.wrapper-modules.wrappers.kitty.wrap {
      inherit pkgs;

      settings = {
        background_opacity = 0.6;
        dynamic_background_opacity = "yes";
        auto_reload_config = -1;

        allow_remote_control = "socket-only";
        listen_on = "unix:\${XDG_RUNTIME_DIR}/kitty-{kitty_pid}";

        include = "$XDG_CACHE_HOME/themes/kitty.conf";
      };

      env.KITTY_CONFIG_DIRECTORY = "${pkgs.runCommand "kitty-config-dir" {} ''
        mkdir -p $out
      ''}";
    };
  };
}
