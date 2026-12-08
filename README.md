Yes this is vibecoded :)

# NixOS Configuration

A NixOS desktop configuration for gaming, development and everyday use, without Home Manager.

## Features

- **Desktop:** Umbriel, Noctalia Shell and Noctalia Greeter.
- **Theming:** Wallpaper-driven colours across desktop and applications.
- **Development:** Neovim (nvf), Git and Repomix.
- **Gaming:** Steam, GE-Proton and Prism Launcher.
- **Applications:** Firefox, Discord (Nixcord), Kitty, Yazi and CLI utilities.
- **Storage:** tmpfs root, Btrfs, Disko and Preservation.

## Structure

```text
modules/
├── features/           # Desktop, programs and services
├── hosts/nixMachine/   # Host configuration
├── system/             # Shared system settings
└── users/user/         # User configuration
templates/              # Package templates
```

## Installation

Boot a NixOS live USB in UEFI mode, connect to the internet, and clone or download this repository. Open a terminal in the repository root.

Before installing, customise:

- `modules/hosts/nixMachine/`: hardware, displays, locale and features.
- `modules/users/user/`: user account and Git identity.
- `modules/hosts/nixMachine/storage/disko.nix`: target disk identifier (see `ls -l /dev/disk/by-id/`).

> [!WARNING]
> The following Disko command **erases the configured disk**. Back up your data and verify the disk identifier first. The root filesystem is ephemeral; files outside the preservation rules may be lost on reboot.

Partition, format and mount the target disk:

```sh
sudo nix --extra-experimental-features "nix-command flakes" run github:nix-community/disko/latest -- --mode destroy,format,mount --flake .#nixMachine
```

Verify that `/mnt/persistent` and `/mnt/nix` are mounted on the intended disk before continuing. Create the required password hashes (enter your chosen passwords when prompted):

```sh
sudo install -d -m 700 /mnt/persistent/secrets
sudo sh -c 'umask 077; mkpasswd -m sha-512 > /mnt/persistent/secrets/user-password'
sudo sh -c 'umask 077; mkpasswd -m sha-512 > /mnt/persistent/secrets/root-password'
```

Keep these files outside Git. Install NixOS and save the configuration on persistent storage before rebooting:

```sh
sudo nixos-install --root /mnt --flake .#nixMachine --no-root-passwd
sudo cp -a . /mnt/persistent/nixos-config
sudo reboot
```

For more information, see the [Disko quickstart](https://github.com/nix-community/disko/blob/master/docs/quickstart.md). This installation procedure has not been tested with the public configuration.

## Usage

Run from the repository root on a compatible, configured NixOS installation:

```sh
# Rebuild
sudo nixos-rebuild switch --flake .#nixMachine

# Update inputs
nix flake update

# Roll back
sudo nixos-rebuild switch --rollback
```

Keep the repository on persistent storage, such as `/persistent/nixos-config`.

## VM Testing

```sh
nix build .#nixosConfigurations.nixMachine.config.system.build.vm
./result/bin/run-nixMachine-vm
```

VM login: `user` / `test` (local testing only).

## Desktop

- `Super + B` — Keybind cheatsheet
- `Super + R` — Application launcher
- `Super + W` — Wallpaper panel
- `Super + L` — Lock screen

Place wallpapers in `~/Pictures/Wallpapers`.

## Status

Formatting, linting and basic evaluation checks have passed. Full build and VM testing of this public version remain unverified.
