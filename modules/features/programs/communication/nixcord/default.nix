{
  self,
  inputs,
  ...
}: {
  programModules.communication.nixcord = {
    config,
    lib,
    pkgs,
    ...
  }: {
    config = lib.mkIf config.features.programs.communication.nixcord.enable {
      environment.systemPackages = [
        self.packages.${pkgs.stdenv.hostPlatform.system}.myDiscord
      ];
    };
  };

  perSystem = {
    lib,
    system,
    ...
  }: let
    pkgs = import inputs.nixpkgs {
      inherit system;
      overlays = [inputs.nixcord.overlays.default];
      config.allowUnfreePredicate = package: lib.getName package == "discord";
    };

    inherit (pkgs) nixcord;
    vencordDir = "share/vencord";

    settings = {
      autoUpdate = false;
      autoUpdateNotification = false;
      notifyAboutUpdates = false;
      transparent = true;
      useQuickCss = true;

      plugins = {
        CharacterCounter.enabled = true;
        Experiments.enabled = true;
        FakeNitro.enabled = true;
        GifProviderSwitcher.enabled = true;
        ImageZoom.enabled = true;
        ShowHiddenChannels.enabled = true;
        ShowHiddenThings.enabled = true;
        SilentTyping.enabled = true;
        VoiceChatDoubleClick.enabled = true;
        VolumeBooster.enabled = true;

        # Vencord merged YoutubeAdblock into BetterYouTubeEmbeds.
        YoutubeAdblock.enabled = true;
        BetterYouTubeEmbeds = {
          enabled = true;
          blockAds = true;
          fixBlockedEmbeds = false;
        };
      };
    };
  in {
    packages.myDiscord = inputs.wrapper-modules.lib.wrapPackage {
      inherit pkgs;

      package = nixcord.discord.override {
        inherit (nixcord) vencord;
        withVencord = true;
        withOpenASAR = false;
        withKrisp = true;
      };

      overrides = [
        {data = discord: import ./_patches/no-splash.nix {inherit pkgs discord;};}
      ];

      binName = "discord";
      aliases = ["Discord"];

      env = {
        VENCORD_USER_DATA_DIR = "${builtins.placeholder "out"}/${vencordDir}";

        DISCORD_USER_DATA_DIR = {
          data = "\${XDG_STATE_HOME:-$HOME/.local/state}";
          esc-fn = inputs.wrapper-modules.lib.escapeShellArgWithEnv;
        };
      };

      constructFiles = {
        vencordSettings = {
          relPath = "${vencordDir}/settings/settings.json";
          content = builtins.toJSON settings;
        };

        vencordQuickCss = {
          relPath = "${vencordDir}/settings/quickCss.css";
          content = builtins.readFile ./_assets/frosted.css;
        };

        # Vencord opens this directory at startup.
        vencordThemes = {
          relPath = "${vencordDir}/themes";
          builder = ''mkdir -p "$2"'';
        };
      };
    };
  };
}
