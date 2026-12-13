{
  flake.modules.nixos.ban-gaming =
    {
      config,
      lib,
      pkgs,
      ...
    }:
    {
      # System requirements
      hardware.graphics = {
        enable = true;
        enable32Bit = true;
      };

      hardware.steam-hardware.enable = true;

      # Package licensing
      nixpkgs.config.allowUnfreePredicate =
        pkg:
        builtins.elem (lib.getName pkg) [
          "steam"
          "steam-unwrapped"
        ];

      # Steam compatibility tools
      programs.steam.extraCompatPackages = [
        pkgs.proton-ge-bin
      ];

      # Personal gaming applications
      home-manager.users.ban.home.packages = [
        config.programs.steam.package
        config.programs.steam.package.run
      ];
    };
}
