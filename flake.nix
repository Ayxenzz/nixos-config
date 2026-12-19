{
  description = "NixOS infrastructure configuration";

  inputs = {
    nixpkgs.url = "nixpkgs/nixos-26.11";

    flake-parts.url = "github:hercules-ci/flake-parts/17c9d6cdfc60c64f4ee8d306f9bc0b4ccb51481e";

    import-tree.url = "github:denful/import-tree";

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
          (inputs.import-tree ./system)
          (inputs.import-tree ./hardware)
          (inputs.import-tree ./users)
        ];

        systems = [ "x86_64-linux" ];

        perSystem = { pkgs, ... }: {
          formatter = pkgs.nixfmt;
        };

        flake.nixosConfigurations.nixos = nixpkgs.lib.nixosSystem {
          system = "x86_64-linux";

          modules = [
            ./hosts/pavilion/default.nix
            config.flake.modules.nixos.hardware-pavilion
            config.flake.modules.nixos.pipewire
            config.flake.modules.nixos.systemd-boot-uefi
            config.flake.modules.nixos.networkmanager
            config.flake.modules.nixos.nix
            config.flake.modules.nixos.zram
            config.flake.modules.nixos.oomd
            config.flake.modules.nixos.tmpfs
            config.flake.modules.nixos.facter-policy
            config.flake.modules.nixos.bluez
            config.flake.modules.nixos.media

            config.flake.modules.nixos.user-ban
            config.flake.modules.nixos.ban-environment
            config.flake.modules.nixos.ban-gaming
            config.flake.modules.nixos.ban-ai
            config.flake.modules.nixos.user-guest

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
