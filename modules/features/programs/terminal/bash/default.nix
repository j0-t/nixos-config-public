_: {
  programModules.terminal.bash = {
    config,
    lib,
    ...
  }: {
    config = lib.mkIf config.features.programs.terminal.bash.enable {
      programs.bash = {
        enable = true;

        promptInit = ''
          PS1='\n\[\e[34m\][\u@\h:\w]\$ \[\e[0m\]'
        '';

        interactiveShellInit = ''
          if [[ -n "$KITTY_INSTALLATION_DIR" ]]; then
            source "$KITTY_INSTALLATION_DIR/shell-integration/bash/kitty.bash"
          fi
        '';
      };
    };
  };
}
