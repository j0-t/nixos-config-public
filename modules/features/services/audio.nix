_: {
  serviceModules.audio = {
    config,
    lib,
    ...
  }: {
    config = lib.mkIf config.features.services.audio.enable {
      security.rtkit.enable = true;

      services.pipewire = {
        enable = true;
        alsa.enable = true;
        pulse.enable = true;
      };

      # Keep the PulseAudio authentication cookie outside ~/.config
      environment.sessionVariables = {
        PULSE_COOKIE = "$HOME/.local/state/pulse/cookie";
      };

      systemd.user.tmpfiles.rules = [
        "d %h/.local/state/pulse 0700 - - -"
      ];
    };
  };
}
