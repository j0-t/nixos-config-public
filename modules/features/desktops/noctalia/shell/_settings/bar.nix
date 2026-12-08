{
  default = {
    position = "top";
    thickness = 32;
    padding = 8;
    widget_spacing = 8;

    margin_edge = 5;
    margin_opposite_edge = 0;

    background_opacity = 0.0;
    compositor_blur = false;
    shadow = false;

    capsule_thickness = 1;

    start = ["group:start"];
    center = ["group:center"];
    end = ["group:end"];

    capsule_group = [
      {
        id = "start";

        members = [
          "launcher"
          "workspaces"
          "active_window"
        ];

        fill = "surface_container";
        foreground = "on_surface";
        padding = 10.0;
        opacity = 1.0;
      }

      {
        id = "center";

        members = [
          "clock"
        ];

        fill = "surface_container";
        foreground = "on_surface";
        padding = 10.0;
        opacity = 1.0;
      }

      {
        id = "end";

        members = [
          "screen-recorder"
          "media"
          "tray"
          "network"
          "bluetooth"
          "volume"
          "notifications"
          "control-center"
          "session"
        ];

        fill = "surface_container";
        foreground = "on_surface";
        padding = 10.0;
        opacity = 1.0;
      }
    ];
  };
}
