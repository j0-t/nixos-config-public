_: {
  noctaliaModules.displays = {
    config,
    lib,
    pkgs,
    ...
  }: {
    environment.etc."umbriel/displays.toml".source = (pkgs.formats.toml {}).generate "umbriel-displays.toml" {
      output = builtins.listToAttrs (
        map (display: {
          inherit (display) name;

          value =
            {
              inherit (display) mode;
              scale = display.scale * 1.0;
              focus_at_startup = display.position == "origin";
              workspaces = 10;
            }
            // lib.optionalAttrs (display.coordinates != null) {
              position = [
                display.coordinates.x
                display.coordinates.y
              ];
            };
        })
        config.displays
      );
    };
  };
}
