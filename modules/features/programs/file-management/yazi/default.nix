{
  self,
  inputs,
  ...
}: {
  programModules.file-management.yazi = {
    config,
    lib,
    pkgs,
    ...
  }: {
    config = lib.mkIf config.features.programs.file-management.yazi.enable {
      environment.systemPackages = [
        self.packages.${pkgs.stdenv.hostPlatform.system}.myYazi
      ];

      programs.bash.interactiveShellInit = ''
        function y() {
          local tmp="$(mktemp -t yazi-cwd.XXXXXX)"
          local cwd

          yazi "$@" --cwd-file="$tmp"

          if cwd="$(cat -- "$tmp")" &&
            [ -n "$cwd" ] &&
            [ "$cwd" != "$PWD" ]; then
            builtin cd -- "$cwd"
          fi

          rm -f -- "$tmp"
        }
      '';
    };
  };

  perSystem = {pkgs, ...}: {
    packages.myYazi = inputs.wrapper-modules.wrappers.yazi.wrap {
      inherit pkgs;

      package = inputs.nixpkgs-unstable.legacyPackages.${pkgs.stdenv.hostPlatform.system}.yazi;

      plugins = {
        inherit
          (inputs.nixpkgs-unstable.legacyPackages.${pkgs.stdenv.hostPlatform.system}.yaziPlugins)
          mount
          git
          chmod
          mediainfo
          office
          piper
          duckdb
          ouch
          ;

        sduf = inputs.yazi-sduf.outPath;
        detailed = inputs.yazi-detailed.outPath;
        whatchanged = inputs.yazi-whatchanged.outPath;
        copy-file-contents = "${inputs.yazi-copy-file-contents}/copy-file-contents.yazi";
        what-size = inputs.yazi-what-size.outPath;
      };

      initLua = ''
        require("git"):setup {
          order = 1500,
        }

        require("duckdb"):setup {
          mode = "standard",
        }

        require("copy-file-contents"):setup {
          append_char = "\n",
          notification = true,
        }

        require("detailed"):setup()

        require("sduf"):setup {
          filled_bg        = "blue",
          filled_bg_warn   = "yellow",
          filled_bg_danger = "red",
          unfilled_bg      = "darkgray",
          text_fg          = "white",
          error_fg         = "red",
          warn_at          = 75,
          danger_at        = 90,
        }
      '';

      settings = {
        theme.flavor = {
          dark = "dynamic";
          light = "dynamic";
        };

        keymap.mgr.prepend_keymap = [
          {
            on = "M";
            run = "plugin mount";
            desc = "Manage drives";
          }
          {
            on = [
              "c"
              "m"
            ];
            run = "plugin chmod";
            desc = "Change file permissions";
          }
          {
            on = [
              "g"
              "c"
            ];
            run = "plugin whatchanged";
            desc = "Browse Git changes";
          }
          {
            on = "<A-y>";
            run = "plugin copy-file-contents";
            desc = "Copy file contents";
          }
          {
            on = "C";
            run = "plugin ouch";
            desc = "Compress files";
          }
          {
            on = [
              "g"
              "s"
            ];
            run = "plugin what-size";
            desc = "Calculate selection size";
          }
        ];

        yazi = {
          mgr = {
            show_hidden = true;
            sort_by = "natural";
            sort_dir_first = true;
            sort_reverse = false;
            linemode = "detailed";
          };

          preview = {
            max_width = 1000;
            max_height = 1000;
          };

          opener.edit = [
            {
              run = "$EDITOR %s";
              block = true;
              desc = "Edit";
            }
          ];

          open.prepend_rules = [
            {
              mime = "text/*";
              use = "edit";
            }
          ];

          plugin = {
            prepend_fetchers = [
              {
                url = "*";
                run = "git";
                group = "git";
              }
              {
                url = "*/";
                run = "git";
                group = "git";
              }
            ];

            prepend_previewers = [
              {
                mime = "{audio,video,image}/*";
                run = "mediainfo";
              }
              {
                url = "*.{doc,docx,xls,xlsx,ppt,pptx,odt,ods,odp}";
                run = "office";
              }
              {
                url = "*.{md,markdown}";
                run = ''piper -- CLICOLOR_FORCE=1 glow -w=$w -s=dark "$1"'';
              }
              {
                url = "*.{csv,tsv,json,parquet,duckdb}";
                run = "duckdb";
              }
              {
                mime = "application/{*zip,tar,bzip2,7z*,rar,xz,zstd,java-archive}";
                run = "ouch";
              }
            ];

            prepend_preloaders = [
              {
                mime = "{audio,video,image}/*";
                run = "mediainfo";
              }
              {
                url = "*.{doc,docx,xls,xlsx,ppt,pptx,odt,ods,odp}";
                run = "office";
              }
              {
                url = "*.{csv,tsv,json,parquet}";
                run = "duckdb";
                multi = false;
              }
            ];
          };
        };
      };

      runShell = [
        ''
          store_config="$YAZI_CONFIG_HOME"
          runtime_config="$XDG_RUNTIME_DIR/yazi-config/$(basename "$(dirname "$store_config")")"
          theme_dir="''${XDG_CACHE_HOME:-$HOME/.cache}/themes/yazi"

          mkdir -p "$runtime_config/flavors"

          for entry in "$store_config"/*; do
            name="$(basename "$entry")"

            if [ "$name" != "flavors" ]; then
              ln -sfnT "$entry" "$runtime_config/$name"
            fi
          done

          ln -sfnT "$theme_dir" "$runtime_config/flavors/dynamic.yazi"

          export YAZI_CONFIG_HOME="$runtime_config"
        ''
      ];

      runtimePkgs = with pkgs; [
        ffmpegthumbnailer
        poppler-utils
        fd
        ripgrep
        fzf
        zoxide
        imagemagick
        p7zip
        ffmpeg
        mediainfo
        libreoffice
        glow
        duckdb
        ouch
        wl-clipboard
      ];
    };
  };
}
