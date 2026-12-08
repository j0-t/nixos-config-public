{
  pkgs,
  discord,
}:
discord.overrideAttrs (old: {
  nativeBuildInputs =
    (old.nativeBuildInputs or [])
    ++ [
      pkgs.asar
      pkgs.python3
    ];

  postFixup =
    (old.postFixup or "")
    + ''
      # Prevent the startup splash from becoming visible.
      archive="$out/opt/Discord/resources/_app.asar"
      if [ ! -f "$archive" ]; then
        echo "Discord splash patch: ASAR not found" >&2
        exit 1
      fi

      workdir="$(mktemp -d)"
      asar extract "$archive" "$workdir"
      export DISCORD_PATCH_DIR="$workdir"

      python3 - <<'PY'
      import os
      from pathlib import Path

      bundle = Path(os.environ["DISCORD_PATCH_DIR"]) / "bundle.js"
      source = bundle.read_text()

      old = "splashWindow.showInactive()"
      if source.count(old) != 1:
          raise SystemExit(
              f"Expected 1 splash call, found {source.count(old)}"
          )

      bundle.write_text(source.replace(old, "(void 0)", 1))
      PY

      asar pack "$workdir" "$archive.new"
      mv "$archive.new" "$archive"
      rm -rf "$workdir"

      # Restore maximized state only when the main window is shown.
      # Electron's maximize() makes a hidden BrowserWindow visible, even
      # when Discord was launched with --start-minimized.
      core_archive="$out/opt/Discord/modules/discord_desktop_core/core.asar"
      if [ ! -f "$core_archive" ]; then
        echo "Discord core patch: ASAR not found" >&2
        exit 1
      fi

      core_dir="$(mktemp -d)"
      asar extract "$core_archive" "$core_dir"
      export DISCORD_CORE_DIR="$core_dir"

      python3 - <<'PY'
      import os
      from pathlib import Path

      bundle = Path(os.environ["DISCORD_CORE_DIR"]) / "bundle.js"
      source = bundle.read_text()

      old = 'settings?.get("IS_MAXIMIZED")&&mainWindow.maximize()'
      new = (
          'settings?.get("IS_MAXIMIZED")&&'
          'mainWindow.once("show",()=>mainWindow.maximize())'
      )

      if source.count(old) != 1:
          raise SystemExit(
              f"Expected 1 initial maximize call, found {source.count(old)}"
          )

      source = source.replace(old, new, 1)

      # NEW: Force native Electron window transparency.
      old_transparency = 'transparent:!1,frame:!1,resizable:!0,show:isVisible'
      new_transparency = 'transparent:!0,frame:!1,resizable:!0,show:isVisible'

      if source.count(old_transparency) != 1:
          raise SystemExit(
              f"Expected 1 main-window transparency option, found {source.count(old_transparency)}"
          )

      source = source.replace(old_transparency, new_transparency, 1)

      bundle.write_text(source)
      PY

      asar pack "$core_dir" "$core_archive.new"
      mv "$core_archive.new" "$core_archive"
      rm -rf "$core_dir"
    '';
})
