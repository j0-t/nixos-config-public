_: {
  perSystem = {pkgs, ...}: {
    themeTargets.qt = {
      template = ./_templates/qtct.conf;
      output = "qt/qtct.conf";

      reload = ''
        for version in 5 6; do
          dir="''${XDG_CONFIG_HOME:-$HOME/.config}/qt''${version}ct"

          if [ -d "$dir" ]; then
            trigger=$(${pkgs.coreutils}/bin/mktemp "$dir/.reload.XXXXXX") || exit 1
            ${pkgs.coreutils}/bin/rm "$trigger"
          fi
        done
      '';
    };
  };
}
