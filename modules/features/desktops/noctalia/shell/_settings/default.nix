{
  inputs,
  lib,
  targets,
}:
{
  wallpaper = import ./wallpaper.nix;

  theme = import ./theme.nix {
    inherit lib targets;
  };

  bar = import ./bar.nix;
  lockscreen = import ./lockscreen.nix;
  idle = import ./idle.nix;
  shell = import ./shell.nix;
  widget = import ./widget.nix;

  brightness.enable_ddcutil = true;
}
// (import ./plugins.nix {
  inherit inputs;
})
