{ ... }:

{
  imports = [
    # User accounts
    ../../users/ban.nix
    ../../users/guest.nix

    # System configuration
    ../../system-config/desktop/fonts.nix
    ../../system-config/gaming/steam.nix
  ];

  # User configurations
  home-manager.users.ban.imports = [
    ../../user-config/ban/base.nix
    ../../user-config/ban/tools.nix
    ../../user-config/ban/environment.nix
  ];

  # Prefer hardware-decodable video codecs on Intel HD 620.
  home-manager.users.ban.programs.firefox.profiles.default.settings = {
    "media.av1.enabled" = false;
  };

  home-manager.users.guest.imports = [
    ../../user-config/guest/base.nix
    ../../user-config/guest/tools.nix
  ];

  # Machine identity
  networking.hostName = "nixos";

  fileSystems."/".options = [ "noatime" ];

  # Limit build concurrency on memory-constrained hardware.
  nix.settings = {
    max-jobs = 1;
    cores = 2;
  };

  # Regional settings
  time.timeZone = "Asia/Singapore";

  # State compatibility
  system.stateVersion = "26.05";
}
