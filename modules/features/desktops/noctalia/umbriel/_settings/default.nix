{inputs}: {
  include.optional.files = [
    "/etc/umbriel/displays.toml"
    "~/.cache/themes/umbriel.toml"
  ];

  general = {
    show_cheatsheet = false;
  };

  environment = {
    XCURSOR_THEME = "Bibata-Modern-Ice";
    XCURSOR_SIZE = "24";
  };

  layout = import ./layout.nix;
  input = import ./input.nix;
  layer_rule = import ./layer-rules.nix;
  window_rule = import ./window-rules.nix;

  keybinds = import ./keybinds.nix {
    inherit inputs;
  };
}
