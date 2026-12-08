_: {
  perSystem = {pkgs, ...}: {
    themeTargets = {
      gtk3 = {
        template = ./_templates/gtk3.css;
        output = "gtk/gtk3.css";

        reload = "${pkgs.writeShellScript "gtk3-reload-theme" ''
          key="/org/gnome/desktop/interface/gtk-theme"

          current=$(${pkgs.dconf}/bin/dconf read "$key")

          if [ "$current" = "'Dynamic-A'" ]; then
            ${pkgs.dconf}/bin/dconf write "$key" "'Dynamic-B'"
          else
            ${pkgs.dconf}/bin/dconf write "$key" "'Dynamic-A'"
          fi
        ''}";
      };

      gtk4 = {
        template = ./_templates/gtk4.css;
        output = "gtk/gtk4.css";
      };
    };
  };
}
