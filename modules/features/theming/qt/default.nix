_: {
  flake.nixosModules.qt-theming = {pkgs, ...}: {
    qt.enable = true;

    environment.variables.QT_QPA_PLATFORMTHEME = "qt5ct";

    environment.systemPackages = [
      (pkgs.libsForQt5.qt5ct.overrideAttrs (old: {
        postPatch =
          (old.postPatch or "")
          + ''
            substituteInPlace src/qt5ct-qtplugin/qt5ctplatformtheme.cpp \
              --replace-fail 'timer->setInterval(3000);' 'timer->setInterval(150);'
          '';
      }))

      (pkgs.qt6Packages.qt6ct.overrideAttrs (old: {
        postPatch =
          (old.postPatch or "")
          + ''
            substituteInPlace src/qt6ct-qtplugin/qt6ctplatformtheme.cpp \
              --replace-fail 'timer->setInterval(3000);' 'timer->setInterval(150);'
          '';
      }))
    ];

    systemd.user.tmpfiles.rules = [
      "d %h/.config/qt5ct 0755 - - -"
      "d %h/.config/qt6ct 0755 - - -"

      ''f+ %h/.config/qt5ct/qt5ct.conf 0644 - - - [Appearance]\ncustom_palette=true\ncolor_scheme_path=%C/themes/qt/qtct.conf\nstyle=Fusion\n''

      ''f+ %h/.config/qt6ct/qt6ct.conf 0644 - - - [Appearance]\ncustom_palette=true\ncolor_scheme_path=%C/themes/qt/qtct.conf\nstyle=Fusion\n''
    ];
  };
}
