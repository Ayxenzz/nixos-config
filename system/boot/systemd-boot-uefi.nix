{
  flake.modules.nixos.systemd-boot-uefi = {
    # Use systemd-boot as the UEFI bootloader.
    boot.loader.systemd-boot.enable = true;

    # Allow NixOS to modify UEFI boot variables.
    boot.loader.efi.canTouchEfiVariables = true;
  };
}
