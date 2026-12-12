{
  description = "NixOS infrastructure configuration";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-26.11";

    flake-parts.url = "github:hercules-ci/flake-parts/17c9d6cdfc60c64f4ee8d306f9bc0b4ccb51481e";

    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };

    mango = {
      url = "github:mangowm/mango";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs =
    inputs@{
      nixpkgs,
      home-manager,
      flake-parts,
      ...
    }:
    flake-parts.lib.mkFlake { inherit inputs; } (
      { config, ... }:
      {
        imports = [
          flake-parts.flakeModules.modules
          ./system/audio/pipewire.nix
        ];

        systems = [ "x86_64-linux" ];

        perSystem = { pkgs, ... }: {
          formatter = pkgs.nixfmt;
        };

        flake.nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";

          modules = [
            ./hosts/pavilion/default.nix

            config.flake.modules.nixos.pipewire

            home-manager.nixosModules.home-manager
            {
              home-manager = {
                useGlobalPkgs = true;
                useUserPackages = true;
                backupFileExtension = "backup";
                extraSpecialArgs = { inherit inputs; };
              };
            }
          ];
        };
      }
    );
}
