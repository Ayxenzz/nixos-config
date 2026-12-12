{
  flake.modules.nixos.hardware-pavilion =
    { ... }:
    {
      hardware.facter.reportPath = ./facter.json;

      # Hardware requirements not covered by the Facter report.
      boot.initrd.availableKernelModules = [
        "usb_storage"
        "rtsx_pci_sdmmc"
      ];

      # The installed drive does not support discard.
      services.fstrim.enable = false;

      fileSystems."/" = {
        device = "/dev/disk/by-uuid/1a2adaf6-688a-4e34-a112-6dae1bc20964";
        fsType = "ext4";
      };

      fileSystems."/boot" = {
        device = "/dev/disk/by-uuid/FB89-20C9";
        fsType = "vfat";
        options = [
          "fmask=0022"
          "dmask=0022"
        ];
      };

      swapDevices = [
        {
          device = "/dev/disk/by-uuid/5b72d480-192c-4e4d-95f2-75204bb7cbf7";
          priority = 10;
        }
      ];
    };
}
