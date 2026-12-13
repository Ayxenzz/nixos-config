{
  flake.modules.nixos.user-ban =
    { pkgs, ... }:
    {
      users.users.ban.isNormalUser = true;

      home-manager.users.ban = {
        home.stateVersion = "26.05";

        home.packages = with pkgs; [
          unzip
          tree
        ];

        programs = {
          git.enable = true;
          vim.enable = true;
          btop.enable = true;

          bash = {
            enable = true;

            shellAliases = {
              nrsfc = "sudo nixos-rebuild switch --flake .";
            };
          };
        };
      };
    };
}
