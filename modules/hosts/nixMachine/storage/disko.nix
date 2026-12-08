{inputs, ...}: {
  hostModules.nixMachine.disko = {
    imports = [
      inputs.disko.nixosModules.disko
    ];

    fileSystems = {
      "/nix".neededForBoot = true;
      "/persistent".neededForBoot = true;
    };

    disko.devices = {
      nodev."/" = {
        fsType = "tmpfs";
        mountOptions = [
          "size=25%"
          "mode=755"
        ];
      };

      disk.main = {
        # Replace with your target disk identifier.
        # Run `ls -l /dev/disk/by-id/` to find available disks.
        # WARNING: Disko can erase all data on the selected disk.
        device = "/dev/disk/by-id/REPLACE_WITH_YOUR_DISK_ID";
        type = "disk";

        content = {
          type = "gpt";

          partitions = {
            boot = {
              name = "boot";
              size = "1M";
              type = "EF02";
            };

            esp = {
              name = "ESP";
              size = "1G";
              type = "EF00";

              content = {
                type = "filesystem";
                format = "vfat";
                mountpoint = "/boot";
                mountOptions = ["umask=0077"];
              };
            };

            root = {
              name = "root";
              size = "100%";

              content = {
                type = "btrfs";
                extraArgs = ["-f"];

                subvolumes = {
                  "/persistent" = {
                    mountOptions = [
                      "subvol=persistent"
                      "noatime"
                    ];
                    mountpoint = "/persistent";
                  };

                  "/nix" = {
                    mountOptions = [
                      "subvol=nix"
                      "noatime"
                    ];
                    mountpoint = "/nix";
                  };
                };
              };
            };
          };
        };
      };
    };
  };
}
