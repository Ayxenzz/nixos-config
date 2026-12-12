{
  flake.modules.nixos.nix = {
    nix = {
      settings = {
        experimental-features = [
          "nix-command"
          "flakes"
        ];
      };

      # Perform deduplication as low-priority background maintenance.
      optimise = {
        automatic = true;
        dates = [ "Mon 03:00" ];
      };

      # Retain recent generations for system rollback.
      gc = {
        automatic = true;
        dates = [ "weekly" ];
        options = "--delete-older-than 14d";
      };
    };
  };
}
