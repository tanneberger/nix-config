{
  description = "Tassilos funky, shitty legacy nix config";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    sops-nix = {
      url = "github:mic92/sops-nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    c3d2-user-module = {
      url = "git+https://gitea.c3d2.de/C3D2/nix-user-module.git";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixos-hardware = {
      url = "github:NixOS/nixos-hardware/master";
    };
    fenix = {
      url = "github:nix-community/fenix/monthly";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    bahnbingo = {
      url = "github:tanneberger/bahn.bingo";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    poettering = {
      url = "github:23x/poetti-soundsystem";
      flake = false;
    };
    microvm = {
      url = "github:astro/microvm.nix";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    website = {
      url = "github:tanneberger/website";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nixvim = {
      url = "github:nix-community/nixvim/nixos-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    nvim = {
      url = "github:NuschtOS/nvim.nix";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.nixvim.follows = "nixvim";
    };
    nix-openclaw.url = "github:openclaw/nix-openclaw";
  };
  outputs = { self, nixpkgs, home-manager, sops-nix, nixos-hardware, fenix, c3d2-user-module, bahnbingo, poettering, microvm, website, nvim, nix-openclaw, ... }@inputs:
    let
      buildSystem = nixpkgs.lib.nixosSystem;
    in
    {
      packages."aarch64-linux".einstein = self.nixosConfigurations.einstein.config.system.build.sdImage;

      nixosConfigurations = {
        bothe = buildSystem rec {
          system = "x86_64-linux";
          specialArgs = { inherit inputs; };
          modules = [
            home-manager.nixosModules.home-manager
            sops-nix.nixosModules.sops
            nixos-hardware.nixosModules.framework-13-7040-amd
            c3d2-user-module.nixosModule
            ./hosts/bothe/configuration.nix
            ./hosts/bothe/network.nix
            ./modules/desktop/printing.nix
            #./modules/desktop/wayland.nix
            ./modules/desktop/gnome.nix
            ./modules/desktop/bluetooth.nix
            ./modules/desktop/gnupg.nix
            ./modules/desktop/base.nix
            ./modules/server/sops.nix
            {
              nixpkgs.overlays = [
                fenix.overlays.default
                nix-openclaw.overlays.default
              ];

              c3d2.audioStreaming = true;

              home-manager.useGlobalPkgs = true;
              home-manager.useUserPackages = true;
              home-manager.extraSpecialArgs = { inherit system inputs; };
              home-manager.users.tanneberger = {
                imports = [
                  nix-openclaw.homeManagerModules.openclaw
                  nvim.homeManagerModules.nvim
                  ./modules/desktop/home.nix
                ];
                programs.openclaw = {
                  enable = true;
                  # Optional: Add runtime plugins like discord, telegram, etc.
                  # runtimePlugins = [ "discord" ];
                };
              };
            }
          ];
        };
        schroedinger = buildSystem {
          system = "x86_64-linux";
          specialArgs = { inherit inputs; };
          modules = [
            ./hosts/schroedinger/configuration.nix
            ./modules/server/base.nix
            ./modules/server/nextcloud.nix
            ./modules/server/bahnbingo.nix
            ./modules/server/poettering.nix
            ./modules/server/website.nix
            ./modules/server/dcc.nix
            ./modules/server/firefly-iii.nix
            ./sops.nix
            ./nginx.nix

            sops-nix.nixosModules.sops
            bahnbingo.nixosModules.default
            microvm.nixosModules.host
            {
              nixpkgs.overlays = [
                bahnbingo.overlays.default
                (_final: _prev: {
                  poettering = poettering;
                })
                website.overlays.default
              ];
              microvm.autostart = [
                "nextcloud-vm"
              ];
            }
          ];
        };
        saxnet = buildSystem {
          system = "x86_64-linux";
          specialArgs = { inherit inputs; };
          modules = [
            #./hosts/schroedinger/configuration.nix
            ./modules/server/base.nix
            "${nixpkgs}/nixos/modules/installer/cd-dvd/installation-cd-minimal.nix"
            #./modules/server/nextcloud.nix
            #./modules/server/bahnbingo.nix
            #./modules/server/poettering.nix
            #./modules/server/website.nix
            #./modules/server/firefly-iii.nix
            #sops-nix.nixosModules.sops
            #bahnbingo.nixosModules.default
            #microvm.nixosModules.host
            {
              nixpkgs.overlays = [
                #bahnbingo.overlays.default
                #(_final: _prev: {
                #  poettering = poettering;
                #})
                #website.overlays.default
              ];
            }
          ];
        };
      };
    };
}
