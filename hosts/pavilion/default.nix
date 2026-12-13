{ ... }:

{
  users.users.ban.extraGroups = [ "wheel" ];

  # Prefer hardware-decodable video codecs on Intel HD 620.
  home-manager.users.ban.programs.firefox.profiles.default.settings = {
    "media.av1.enabled" = false;
  };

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
