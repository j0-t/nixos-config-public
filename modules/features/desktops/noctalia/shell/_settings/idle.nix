{
  behavior_order = [
    "lock"
    "screen-off"
    "suspend"
  ];

  pre_action_fade_seconds = 1.0;

  behavior = {
    lock = {
      enabled = true;
      timeout = 300;
      action = "lock";
    };

    screen-off = {
      enabled = false;
      timeout = 600;
      action = "screen_off";
    };

    suspend = {
      enabled = true;
      timeout = 600;
      action = "lock_and_suspend";
    };
  };
}
