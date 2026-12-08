{self, ...}: {
  hostModules.nixMachine.preservation = {
    imports = [
      self.nixosModules.preservation
    ];

    users = {
      mutableUsers = false;

      users = {
        user.hashedPasswordFile = "/persistent/secrets/user-password";
        root.hashedPasswordFile = "/persistent/secrets/root-password";
      };
    };

    boot.tmp.cleanOnBoot = true;

    preservation.preserveAt."/persistent" = {
      directories = [
        "/var/log"
        "/var/lib/bluetooth"
        "/var/lib/systemd/timers"
        "/var/lib/NetworkManager"
        "/var/lib/systemd/rfkill"

        {
          directory = "/var/lib/noctalia-greeter";
          user = "greeter";
          group = "greeter";
          mode = "0750";
        }

        {
          directory = "/tmp";
          mode = "1777";
        }

        {
          directory = "/etc/NetworkManager/system-connections";
          mode = "0700";
        }
      ];

      users.user = {
        directories = [
          "Documents"
          "Pictures"
          "Videos"
          "Music"

          {
            directory = ".ssh";
            mode = "0700";
          }

          ".local/state/wireplumber"
          ".local/state/mozilla"
          ".local/state/discord"
          ".local/share/Steam"
          ".local/share/PrismLauncher"
          ".config/vm-curator"
          "vm-space"
        ];

        files = [
          ".bash_history"
        ];
      };
    };

    systemd.tmpfiles.settings.preservation = {
      "/home/user/.local".d = {
        user = "user";
        group = "users";
        mode = "0755";
      };

      "/home/user/.local/share".d = {
        user = "user";
        group = "users";
        mode = "0755";
      };

      "/home/user/.local/state".d = {
        user = "user";
        group = "users";
        mode = "0755";
      };
    };
  };
}
