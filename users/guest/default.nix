{
  flake.modules.nixos.user-guest =
    { pkgs, ... }:
    {
      users.users.guest.isNormalUser = true;

      home-manager.users.guest = {
        home.stateVersion = "26.05";

        home.packages = with pkgs; [
          unzip
          tree
        ];

        programs = {
          git.enable = true;
          vim.enable = true;
          btop.enable = true;
          bash.enable = true;
        };
      };
    };
}
