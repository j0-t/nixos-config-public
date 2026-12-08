{
  self,
  inputs,
  ...
}: {
  programModules.development.repomix = {
    config,
    lib,
    pkgs,
    ...
  }: {
    config = lib.mkIf config.features.programs.development.repomix.enable {
      environment.systemPackages = [
        self.packages.${pkgs.stdenv.hostPlatform.system}.repomix
      ];
    };
  };

  perSystem = {pkgs, ...}: {
    packages.repomix = inputs.wrapper-modules.lib.wrapPackage {
      inherit pkgs;

      package = pkgs.repomix;

      flags = {
        "--style" = "markdown";
        "--output-show-line-numbers" = true;
        "--truncate-base64" = true;

        "--ignore" = builtins.concatStringsSep "," [
          # Environment variables
          "**/.env"
          "**/.env.*"
          "**/.envrc.local"
          "**/.envrc.private"

          # Credentials
          "**/secrets/**"
          "**/credentials/**"
          "**/credentials.json"
          "**/secrets.json"

          # Authentication
          "**/.netrc"
          "**/.npmrc"
          "**/.pypirc"
          "**/.git-credentials"
          "**/.aws/**"
          "**/.docker/config.json"

          # Private keys
          "**/*.pem"
          "**/*.key"
          "**/*.p12"
          "**/*.pfx"
          "**/.ssh/**"
          "**/.gnupg/**"
          "**/id_rsa"
          "**/id_ed25519"
          "**/id_ecdsa"
          "**/id_dsa"

          # NixOS secrets
          "**/*.age"
          "**/secrets.yaml"
          "**/secrets.yml"
          "**/*.sops.yaml"
          "**/*.sops.yml"

          # Java / Android keystores
          "**/*.jks"
          "**/*.keystore"

          # Infrastructure
          "**/*.tfstate"
          "**/*.tfstate.*"
          "**/kubeconfig"
          "**/.kube/**"

          # Password databases
          "**/*.kdbx"
        ];
      };

      runtimePkgs = [
        pkgs.git
      ];
    };
  };
}
