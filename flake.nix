{
  description = "My NixOS Configuration";

  inputs = {
    flake-parts.url = "github:hercules-ci/flake-parts";
    import-tree.url = "github:vic/import-tree";
    wrapper-modules.url = "github:BirdeeHub/nix-wrapper-modules";

    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nixpkgs-unstable.url = "github:NixOS/nixpkgs/nixos-unstable";
    nixpkgs-master.url = "github:NixOS/nixpkgs/master";

    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    preservation.url = "github:nix-community/preservation";

    # Noctalia desktop ecosystem
    noctalia.url = "github:noctalia-dev/noctalia/v5.6.0";
    umbriel.url = "github:noctalia-dev/umbriel";
    noctalia-greeter.url = "github:noctalia-dev/noctalia-greeter/v1.7.1";

    nixcord.url = "github:4evy/nixcord";

    nvf.url = "github:NotAShelf/nvf";
    noctalia-nvim = {
      url = "github:keremimo/noctalia.nvim";
      flake = false;
    };

    noctalia-plugins = {
      url = "github:noctalia-dev/official-plugins";
      flake = false;
    };

    # Yazi plugins
    yazi-sduf = {
      url = "github:shafayetejaman/sduf.yazi";
      flake = false;
    };

    yazi-whatchanged = {
      url = "github:WhoSowSee/whatchanged.yazi";
      flake = false;
    };

    yazi-copy-file-contents = {
      url = "github:AnirudhG07/plugins-yazi";
      flake = false;
    };

    yazi-what-size = {
      url = "github:pirafrank/what-size.yazi";
      flake = false;
    };

    yazi-detailed = {
      url = "github:drekunia/detailed.yazi";
      flake = false;
    };

    noctalia-templates = {
      url = "github:noctalia-dev/community-templates";
      flake = false;
    };
  };

  outputs = inputs: inputs.flake-parts.lib.mkFlake {inherit inputs;} (inputs.import-tree ./modules);
}
