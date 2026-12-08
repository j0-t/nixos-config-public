_: {
  perSystem = {pkgs, ...}: {
    themeTargets.kitty = {
      template = ./_templates/kitty.conf;
      output = "kitty.conf";

      reload = "${pkgs.writeShellScript "kitty-reload-colors" ''
        for socket in "$XDG_RUNTIME_DIR"/kitty-*; do
          [ -S "$socket" ] || continue

          ${pkgs.kitty}/bin/kitten @ \
            --to "unix:$socket" \
            set-colors \
            --all \
            --configured \
            "''${XDG_CACHE_HOME:-$HOME/.cache}/themes/kitty.conf"
        done
      ''}";
    };
  };
}
