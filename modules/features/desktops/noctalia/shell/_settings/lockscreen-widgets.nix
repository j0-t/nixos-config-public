{
  lib,
  displays,
}: {
  enabled = true;

  widget = builtins.listToAttrs (
    lib.concatMap (display: let
      mode = builtins.match "([0-9]+)x([0-9]+)(@.*)?" display.mode;
    in
      lib.optional (mode != null) {
        name = "lockscreen-login-box@${display.name}";

        value = {
          type = "login_box";
          output = display.name;
          enabled = display.position == "origin";

          cx = lib.toInt (builtins.elemAt mode 0) / (2.0 * display.scale);
          cy = lib.toInt (builtins.elemAt mode 1) / (2.0 * display.scale);

          settings.show_unlock_hint = false;
        };
      })
    displays
  );
}
