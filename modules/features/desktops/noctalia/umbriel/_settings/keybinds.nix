{inputs}: let
  defaults =
    (builtins.fromTOML (
      builtins.readFile "${inputs.umbriel}/examples/config.toml"
    )).keybinds;

  custom = {
    # Applications
    "Mod+R" = {
      action = "spawn noctalia msg panel-toggle launcher";
      repeat = false;
    };

    # Wallpaper
    "Mod+W" = "spawn noctalia msg panel-toggle wallpaper";
    "Mod+Shift+W" = "spawn noctalia msg wallpaper-random";
    "Mod+Ctrl+W" = "spawn noctalia msg wallpaper-next";

    # Window management
    "Mod+V" = "window-toggle-floating";
    "Mod+Shift+Left" = "window-move-left";
    "Mod+Shift+Right" = "window-move-right";

    # Window resizing
    "Mod+BracketLeft" = "window-cycle-primary-extent-back";
    "Mod+BracketRight" = "window-cycle-primary-extent";

    # Layout
    "Mod+J" = "layout-toggle-split";

    # Tab groups
    "Mod+G" = {
      action = "column-toggle-tabbed";
      repeat = false;
    };

    # Session
    "Mod+L" = "spawn noctalia msg session lock";

    # Tenth workspace
    "Mod+0" = "workspace-switch 10";
    "Mod+Shift+0" = "window-move-to-workspace 10";

    # Keybinds Cheatsheet
    "Mod+B" = {
      action = "cheatsheet-toggle";
      repeat = false;
    };
  };
in
  (builtins.removeAttrs defaults [
    "Mod"
    "Mod+R"
    "Mod+Shift+R"
  ])
  // custom
