{
  description = "NixOS configuration for And-Z13 (ThinkPad Z13)";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";
    nixos-hardware.url = "github:NixOS/nixos-hardware/master";
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    zen-browser = {
      url = "github:0xc000022070/zen-browser-flake";
      inputs.nixpkgs.follows = "nixpkgs-unstable";
    };
  };

  outputs =
    inputs@{
      nixpkgs,
      nixpkgs-unstable,
      nixos-hardware,
      disko,
      home-manager,
      zen-browser,
      ...
    }:
    let
      # Overlay: exposes `pkgs.unstable.<pkg>` and `pkgs.unofficial.<pkg>`.
      # NOTE: keep until we verify no module uses them, then remove
      # nixpkgs-unstable and this overlay together.
      packageOverlay =
        final: prev:
        let
          system = final.stdenv.hostPlatform.system;
        in
        {
          unstable = import nixpkgs-unstable {
            inherit system;
            config = prev.config;
          };
          unofficial = import ./pkgs { pkgs = final; };
        };

      baseModules = [
        ./base
        {
          nixpkgs.overlays = [ packageOverlay ];
        }
      ];

      # Simplified: Linux-only host builder
      mkHost =
        {
          host,
          system,
          nixpkgsSource ? nixpkgs,
          homeManagerSource ? home-manager,
          extraModules ? [ ],
        }:
        nixpkgsSource.lib.nixosSystem {
          inherit system;
          specialArgs = {
            inherit inputs;
            # Used by base/default.nix (imports ./linux.nix or ./darwin.nix)
            platform = nixpkgsSource.lib.systems.elaborate system;
          };
          modules =
            baseModules
            ++ [
              disko.nixosModules.disko
              homeManagerSource.nixosModules.home-manager
            ]
            ++ extraModules
            ++ [
              {
                networking.hostName = host;
              }
              ./hosts/${host}.nix
            ];
        };
    in
    {
      nixosConfigurations = {
        And-Z13 = mkHost {
          host = "And-Z13";
          system = "x86_64-linux";
          extraModules = [
            nixos-hardware.nixosModules.lenovo-thinkpad-z13-gen1
          ];
        };
      };
    };
}{
  description = "NixOS configuration for And-Z13 (ThinkPad Z13)";

  inputs = {
    nixpkgs.url = "github:nixos/nixpkgs/nixos-26.05";
    nixpkgs-unstable.url = "github:nixos/nixpkgs/nixos-unstable";
    nixos-hardware.url = "github:NixOS/nixos-hardware/master";
    disko = {
      url = "github:nix-community/disko";
      inputs.nixpkgs.follows = "nixpkgs";
    };
    home-manager = {
      url = "github:nix-community/home-manager/release-26.05";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{
      nixpkgs,
      nixpkgs-unstable,
      nixos-hardware,
      disko,
      home-manager,
      ...
    }:
    let
      # Overlay: exposes `pkgs.unstable.<pkg>` and `pkgs.unofficial.<pkg>`.
      # NOTE: keep until we verify no module uses them, then remove
      # nixpkgs-unstable and this overlay together.
      packageOverlay =
        final: prev:
        let
          system = final.stdenv.hostPlatform.system;
        in
        {
          unstable = import nixpkgs-unstable {
            inherit system;
            config = prev.config;
          };
          unofficial = import ./pkgs { pkgs = final; };
        };

      baseModules = [
        ./base
        {
          nixpkgs.overlays = [ packageOverlay ];
        }
      ];

      # Simplified: Linux-only host builder
      mkHost =
        {
          host,
          system,
          nixpkgsSource ? nixpkgs,
          homeManagerSource ? home-manager,
          extraModules ? [ ],
        }:
        nixpkgsSource.lib.nixosSystem {
          inherit system;
          specialArgs = {
            inherit inputs;
            # Used by base/default.nix (imports ./linux.nix or ./darwin.nix)
            platform = nixpkgsSource.lib.systems.elaborate system;
          };
          modules =
            baseModules
            ++ [
              disko.nixosModules.disko
              homeManagerSource.nixosModules.home-manager
            ]
            ++ extraModules
            ++ [
              {
                networking.hostName = host;
              }
              ./hosts/${host}.nix
            ];
        };
    in
    {
      nixosConfigurations = {
        And-Z13 = mkHost {
          host = "And-Z13";
          system = "x86_64-linux";
          extraModules = [
            nixos-hardware.nixosModules.lenovo-thinkpad-z13-gen1
          ];
        };
      };
    };
}
