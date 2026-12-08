{
  enabled = true;
  per_monitor_directories = true;
  directory = "~/Pictures/Wallpapers";

  automation = {
    enabled = true;
    interval_seconds = 120;
    order = "random";
    recursive = true;
    pause_on_fullscreen = true;
  };

  transition = [
    "fade"
    "wipe"
    "disc"
    "zoom"
  ];

  transition_duration = 1500;
  transition_on_startup = true;
  sync_transitions = true;
}
