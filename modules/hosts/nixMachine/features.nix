{
  self,
  config,
  ...
}: {
  hostModules.nixMachine.features = {
    imports = with self.nixosModules; [
      programs
      services
      user-dirs
      virtualisation
      gtk-theming
      qt-theming

      # Select display manager.
      config.displayManagerModules.noctalia

      # Import all available desktops:
      # desktops

      # Alternatively, import specific desktops:
      # config.desktopModules.hyprland
      config.desktopModules.noctalia
    ];

    features = {
      programs = {
        enable = true;

        communication.nixcord.autostart.enable = true;
        gaming.steam.autostart.enable = true;
      };

      services.enable = true;
      virtualisation.vm-curator.enable = true;

      # Program enable hierarchy:
      # Global → Group → Individual program
      #
      # Groups inherit the global enable value.
      # Programs inherit their group's enable value.
      # Explicit settings override inherited defaults.

      # Disable a group:
      # programs.monitoring.enable = false;

      # Disable an individual program:
      # programs.networking.wget.enable = false;

      # Enable a program within a disabled group:
      # programs.monitoring.enable = false;
      # programs.monitoring.btop.enable = true;
    };
  };
}
