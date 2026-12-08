{
  self,
  inputs,
  ...
}: {
  programModules.monitoring.btop = {
    config,
    lib,
    pkgs,
    ...
  }: {
    config = lib.mkIf config.features.programs.monitoring.btop.enable {
      environment.systemPackages = [
        self.packages.${pkgs.stdenv.hostPlatform.system}.btop
      ];
    };
  };

  perSystem = {pkgs, ...}: {
    packages.btop = inputs.wrapper-modules.wrappers.btop.wrap {
      inherit pkgs;

      package = pkgs.btop-rocm;

      flags."--themes-dir" = {
        data = "\${XDG_CACHE_HOME:-$HOME/.cache}/themes";
        esc-fn = value: ''"${value}"'';
      };

      settings = {
        show_boxes = "cpu mem net proc gpu0";
        update_ms = 1000;

        # GPU
        show_gpu_info = "On";
        gpu_mirror_graph = false;
        graph_symbol_gpu = "default";

        # Appearance
        color_theme = "btop";
        theme_background = false;
        truecolor = true;
        rounded_corners = true;

        # CPU
        show_cpu_freq = true;
        show_temp = true;
        check_temp = true;

        # Memory
        show_disks = true;
        show_swap = true;
      };
    };
  };
}
