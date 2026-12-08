_: {
  # Retain pkgs for the optional kernel override.
  # deadnix: skip
  hostModules.nixMachine.system-overrides = {pkgs, ...}: {
    # Host-specific overrides for shared system defaults.
    # Uncomment only the settings you want to override.
    # All examples are inactive by default.

    # Bluetooth
    # hardware.bluetooth.enable = false;
    # hardware.bluetooth.powerOnBoot = false;

    # Memory
    # zramSwap.enable = false;
    # zramSwap.memoryPercent = 50;

    # Networking
    # systemd.services.NetworkManager-wait-online.enable = true;

    # Environment (XDG base directories)
    # Changing these paths does not migrate existing application data.
    # environment.sessionVariables = {
    #   XDG_CONFIG_HOME = "$HOME/.config";
    #   XDG_CACHE_HOME = "$HOME/.cache";
    #   XDG_DATA_HOME = "$HOME/.local/share";
    #   XDG_STATE_HOME = "$HOME/.local/state";
    # };

    # Nix package policy
    # nixpkgs.config.allowUnfree = false;

    # Nix garbage collection
    # nix.gc.automatic = false;
    # nix.gc.dates = "daily";
    # nix.gc.options = "--delete-older-than 14d";

    # Optional Nix store optimisation
    # nix.settings.auto-optimise-store = false;

    # -------------------------------------------------------------------------
    # DANGER ZONE
    # These overrides may affect bootability, hardware or network access.
    # Review dependencies and keep a known-good boot generation before use.
    # -------------------------------------------------------------------------

    # Bootloader
    # Only disable systemd-boot if a replacement bootloader is configured.
    # boot.loader.systemd-boot.enable = false;

    # Prevent changes to EFI firmware boot entries.
    # boot.loader.efi.canTouchEfiVariables = false;

    # Kernel
    # Use the default Nixpkgs kernel instead of linuxPackages_latest.
    # boot.kernelPackages = pkgs.linuxPackages;

    # Graphics
    # Disabling graphics may prevent the desktop session from starting.
    # hardware.graphics.enable = false;

    # Disabling 32-bit graphics may break Steam and Proton games.
    # hardware.graphics.enable32Bit = false;

    # Network management
    # Only disable NetworkManager if alternative networking is configured.
    # networking.networkmanager.enable = false;
  };
}
