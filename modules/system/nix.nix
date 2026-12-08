_: {
  systemModules.nix = {lib, ...}: {
    # Allow installation of proprietary software.
    nixpkgs.config.allowUnfree = lib.mkDefault true;

    nix = {
      settings.experimental-features = [
        "nix-command"
        "flakes"
      ];

      gc = {
        automatic = lib.mkDefault true;
        dates = lib.mkDefault "weekly";
        options = lib.mkDefault "--delete-older-than 7d";
      };
    };
  };
}
