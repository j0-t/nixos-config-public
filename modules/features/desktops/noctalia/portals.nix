_: {
  noctaliaModules.portals = _: {
    xdg.portal.config.umbriel = {
      default = [
        "umbriel"
        "gtk"
      ];

      "org.freedesktop.impl.portal.FileChooser" = [
        "termfilechooser"
        "gtk"
      ];
    };
  };
}
