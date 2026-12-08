{self, ...}: {
  programModules.browsers.firefox = {
    config,
    lib,
    pkgs,
    ...
  }: {
    config = lib.mkIf config.features.programs.browsers.firefox.enable {
      programs.firefox = {
        enable = true;
        package = self.packages.${pkgs.stdenv.hostPlatform.system}.firefox;

        policies = {
          DisableTelemetry = true;
          DisableFirefoxStudies = true;

          ExtensionSettings = {
            "pywalfox@frewacom.org" = {
              installation_mode = "force_installed";
              install_url = "https://addons.mozilla.org/firefox/downloads/latest/pywalfox/latest.xpi";
            };
          };
        };

        preferences = {
          "widget.use-xdg-desktop-portal.file-picker" = 1;
        };
      };
    };
  };

  perSystem = {pkgs, ...}: {
    packages.firefox = pkgs.firefox.overrideAttrs (old: {
      makeWrapperArgs =
        old.makeWrapperArgs
        ++ [
          "--set"
          "MOZ_LEGACY_PROFILES"
          "1"
          "--run"
          ''export XDG_CONFIG_HOME="$HOME/.local/state"''
        ];
    });
  };
}
