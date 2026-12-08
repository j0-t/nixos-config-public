{
  setup_wizard_enabled = false;

  polkit_agent = true;

  launch_apps_as_systemd_services = true;

  clipboard_enabled = true;
  clipboard_keep_from_closed_apps = true;

  screenshot = import ./screenshots.nix;

  greeter_sync.auto_sync = true;

  panel.transparency_mode = "glass";
}
