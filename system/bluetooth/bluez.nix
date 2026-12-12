{
  flake.modules.nixos.bluez =
    { config, lib, ... }:
    {
      config = lib.mkIf ((config.hardware.facter.report.hardware.bluetooth or [ ]) != [ ]) {
        hardware.bluetooth = {
          enable = true;
          powerOnBoot = false;
        };
      };
    };
}
