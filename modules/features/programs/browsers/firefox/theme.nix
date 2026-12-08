_: {
  perSystem = _: {
    themeTargets.firefox = {
      template = ./_templates/pywalfox.json;
      output = "../wal/colors.json";
      postAction = "firefox-theme";
    };
  };
}
