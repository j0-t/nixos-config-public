{inputs}: {
  plugins = {
    enabled = [
      "noctalia/screen_recorder"
    ];

    source = [
      {
        name = "official";
        kind = "path";
        location = "${inputs.noctalia-plugins}";
        enabled = true;
      }
    ];
  };

  plugin_settings."noctalia/screen_recorder" = {
    video_source = "focused";
    video_codec = "hevc";
    show_cursor = false;

    replay_enabled = true;
    replay_duration = 60;
  };
}
