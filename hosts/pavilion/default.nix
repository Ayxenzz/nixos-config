{ lib, ... }:

{
  imports = [
    # Hardware
    ./hardware.nix

    # User accounts
    ../../users/ban.nix
    ../../users/guest.nix

    # System configuration
    ../../system-config/boot/systemd-boot-uefi.nix
    ../../system-config/networking/network-manager.nix
    ../../system-config/audio/pipewire.nix
    ../../system-config/graphics/intel-media.nix
    ../../system-config/desktop/fonts.nix
    ../../system-config/memory/zram.nix
    ../../system-config/memory/oomd.nix
    ../../system-config/storage/tmpfs.nix
    ../../system-config/nix.nix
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

  # Hardware detection
  hardware.facter.reportPath = ./facter.json;

  # Keep Bluetooth available without automatically powering on the radio.
  hardware.bluetooth.powerOnBoot = false;

  # Storage
  swapDevices = lib.mkForce [
    {
      device = "/dev/disk/by-uuid/5b72d480-192c-4e4d-95f2-75204bb7cbf7";
      priority = 10;
    }
  ];

  # The installed drive does not support discard.
  services.fstrim.enable = false;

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
