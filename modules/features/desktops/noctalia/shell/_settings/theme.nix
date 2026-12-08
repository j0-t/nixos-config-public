{
  lib,
  targets,
}: {
  source = "wallpaper";
  mode = "dark";
  wallpaper_scheme = "m3-content";

  templates = {
    enable_builtin_templates = false;
    enable_community_templates = false;

    user = import ./_theme-adapter.nix {
      inherit lib targets;
    };
  };
}
