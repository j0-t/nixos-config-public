_: {
  hostModules.nixMachine.locale = {
    host.location = {
      city = "Sydney";
      country = "Australia";
    };

    time.timeZone = "Australia/Sydney";

    i18n.defaultLocale = "en_AU.UTF-8";

    environment.sessionVariables = {
      HOST_LC_ALL = "en_AU.UTF-8";
    };
  };
}
