{
  description = "NixOS Configurations";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-unstable"; # Package Repository
    nixos-hardware.url = "github:nixos/nixos-hardware/master"; # NixOS Hardware Modules

    # User Environment Management
    home-manager = {
      url = "github:nix-community/home-manager/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Secret Provisioning
    sops-nix = {
      url = "github:mic92/sops-nix/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    nix-flatpak.url = "github:gmodena/nix-flatpak/latest"; # Flatpak Management
    nixvim.url = "github:nix-community/nixvim/main"; # Neovim Configuration

    # Wayland Compositor
    niri-flake = {
      url = "github:epireyn/niri-flake/main";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Wayland Compositor
    umbriel = {
      url = "github:noctalia-dev/umbriel/main";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # VPN Client
    windscribe-nix = {
      url = "github:syntheit/windscribe-nix/main";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # Web Browser (Blink Engine)
    helium-browser-nix-flake = {
      url = "github:schembriaiden/helium-browser-nix-flake/main";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    # VS Code Extensions
    nix4vscode = {
      url = "github:nix-community/nix4vscode/master";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    dolphin-overlay.url = "github:gipphe/dolphin-overlay/main"; # Repopulate Application List Outside Plasma (Workaround)

    # SOPS Secrets
    nixos-secrets = {
      flake = false;
      url = "git+ssh://git@github.com/0fficersally/nixos-secrets.git?ref=main&shallow=1";
    };
  };

  outputs = {
    self,
    nixpkgs,
    nixos-hardware,
    home-manager,
    sops-nix,
    nix-flatpak,
    nixvim,
    niri-flake,
    umbriel,
    windscribe-nix,
    helium-browser-nix-flake,
    nix4vscode,
    dolphin-overlay,
    nixos-secrets,
    ...
  }: {
    nixosConfigurations = {
      # Framework Laptop 16
      lapis = nixpkgs.lib.nixosSystem {
        modules = [
          # NixOS Modules
          nixos-hardware.nixosModules.framework-16-amd-ai-300-series
          home-manager.nixosModules.home-manager
          sops-nix.nixosModules.sops
          niri-flake.nixosModules.niri
          windscribe-nix.nixosModules.windscribe
          ./hosts/lapis/configuration.nix

          # Home Manager Modules
          {
            home-manager = {
              sharedModules = [ sops-nix.homeManagerModules.sops ];

              users.lysan.imports = [
                nix-flatpak.homeManagerModules.nix-flatpak
                nixvim.homeModules.nixvim
                umbriel.homeModules.default
              ];

              extraSpecialArgs = { inherit self helium-browser-nix-flake nix4vscode dolphin-overlay nixos-secrets; }; # Exposed to Home Manager
            };
          }
        ];

        specialArgs = { inherit windscribe-nix nixos-secrets; }; # Exposed to NixOS
      };

      # Home Server
      peridot = nixpkgs.lib.nixosSystem {
        modules = [
          # NixOS Modules
          sops-nix.nixosModules.sops
          ./hosts/peridot/configuration.nix

          # Home Manager Modules
          {
            home-manager = {
              sharedModules = [ sops-nix.homeManagerModules.sops ];

              users.lysan.imports = [
                nixvim.homeModules.nixvim
              ];

              extraSpecialArgs = { inherit nixos-secrets; }; # Exposed to Home Manager
            };
          }
        ];

        specialArgs = { inherit nixos-secrets; }; # Exposed to NixOS
      };
    };
  };
}
