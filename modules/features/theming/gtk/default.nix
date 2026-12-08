_: {
  flake.nixosModules.gtk-theming = {pkgs, ...}: let
    baseTheme = "${pkgs.adw-gtk3}/share/themes/adw-gtk3-dark/gtk-3.0";
  in {
    environment.systemPackages = [
      pkgs.adw-gtk3
      pkgs.gsettings-desktop-schemas
    ];

    nixpkgs.overlays = [
      (_: prev: {
        gtk4 = prev.gtk4.overrideAttrs (old: {
          patches =
            (old.patches or [])
            ++ [
              ./_patches/gtk4-user-css-live-reload.patch
            ];
        });
      })
    ];

    programs.dconf = {
      enable = true;

      profiles.user.databases = [
        {
          settings."org/gnome/desktop/interface" = {
            gtk-theme = "Dynamic-A";
            color-scheme = "prefer-dark";
          };
        }
      ];
    };

    systemd.user.tmpfiles.rules =
      [
        # GTK 4
        "d %h/.config/gtk-4.0 0755 - - -"
        "L+ %h/.config/gtk-4.0/gtk.css - - - - %C/themes/gtk/gtk4.css"
      ]
      # GTK 3
      ++ builtins.concatMap (name: [
        "d %h/.local/share/themes/${name}/gtk-3.0 0755 - - -"

        ''f+ %h/.local/share/themes/${name}/gtk-3.0/gtk.css 0644 - - - @import url("file://${baseTheme}/gtk.css");\n@import url("file://%C/themes/gtk/gtk3.css");\n''

        "L %h/.local/share/themes/${name}/gtk-3.0/gtk-dark.css - - - - gtk.css"
      ]) [
        "Dynamic-A"
        "Dynamic-B"
      ];
  };
}
