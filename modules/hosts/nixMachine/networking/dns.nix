_: {
  hostModules.nixMachine.dns = _: {
    networking = {
      networkmanager.dns = "none";

      nameservers = [
        "1.1.1.1" # Cloudflare
        "8.8.8.8" # Google
      ];
    };
  };
}
