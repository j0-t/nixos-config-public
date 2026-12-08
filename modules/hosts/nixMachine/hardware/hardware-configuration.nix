# Example hardware configuration for an AMD x86_64 desktop.
# Adjust kernel modules and CPU microcode settings for your hardware.
# Use nixos-generate-config --show-hardware-config as a reference.
{
  hostModules.nixMachine.hardware = {
    config,
    lib,
    ...
  }: {
    boot = {
      initrd = {
        availableKernelModules = [
          "nvme"
          "xhci_pci"
          "ahci"
          "usbhid"
          "usb_storage"
          "sd_mod"
        ];

        kernelModules = [];
      };

      kernelModules = ["kvm-amd"];
      extraModulePackages = [];
    };

    nixpkgs.hostPlatform = lib.mkDefault "x86_64-linux";

    hardware.cpu.amd.updateMicrocode = lib.mkDefault config.hardware.enableRedistributableFirmware;
  };
}
