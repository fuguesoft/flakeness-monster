{
  inputs = {
    # This is pointing to an unstable release.
    # If you prefer a stable release instead, you can this to the latest number shown here: https://nixos.org/download
    # i.e. nixos-24.11
    # Use `nix flake update` to update the flake to the latest revision of the chosen release channel.
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-unstable";
    # mnw.url = "github:Gerg-L/mnw";

    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    graphite = {
      url = "github:GraphiteEditor/Graphite";
    };

    quickshell = {
      url = "git+https://git.outfoxxed.me/outfoxxed/quickshell";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    qml-niri = {
      url = "github:imiric/qml-niri/main";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.quickshell.follows = "quickshell";
    };

    concord = {
      # url = "github:chojs23/concord/f6f783aa257840addcb8b2d10e7fea597f310a48";
      url = "github:chojs23/concord/";
    };

    yt-x = {
      url = "github:Benexl/yt-x";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    kabmat = {
      url = "github:fuguesoft/packaging-practice";
      flake = false;
    };

    # affinity-nix.url = "github:mrshmllow/affinity-nix";

    iamb = {
      url = "github:ulyssa/iamb"; # main project
      # url = "github:VAWVAW/iamb"; # more featureful fork
      # url = "path:/home/fugue/dev/nix/packaging/iamb";
      # flake = false;
    };

    glide = {
      url = "github:glide-browser/glide";
    };

    canban = {
      url = "github:fuguesoft/canban/feat/nix-compat";
    };

    flow = {
      url = "path:/home/fugue/dev/nix/packaging/flow";
    };

    # kanban-tui = {
    #   url = "path:///home/fugue/dev/nix/kanban-tui/";
    # };
    # mpv-youtube-search = {
    #   url = "github:willswats/mpv-youtube-search";
    # };

  };

  outputs =
    inputs@{
      self,
      nixpkgs,
      # mnw,
      home-manager,
      # affinity-nix,
      # iamb-vaw,
      # quickshell,
      # qml-niri,
      ...
    }:
    let
      system = "x86_64-linux";
      pkgs = nixpkgs.legacyPackages.${system};
      nixosSystem = nixpkgs.lib.nixosSystem;
      homeManagerConfiguration = home-manager.lib.homeManagerConfiguration;
    in
    {
      # NOTE: 'nixos' is the default hostname
      nixosConfigurations = {
        indigo = nixosSystem {
          inherit system;
          specialArgs = { inherit inputs; };
          modules = [
            ./configuration.nix
            ./desktop
            ./keyboard
            ./env
          ];
        };
        # another hostname
      };
      homeConfigurations = {
        "fugue" = homeManagerConfiguration {
          inherit pkgs;
          extraSpecialArgs = { inherit inputs; };
          modules = [
            ./home-manager/home.nix
            # mnw.homeManagerModules.mnw
          ];
        };
      };
    };
}
