{
  flake.modules.nixos.facter-policy = {
    # Optional functionality is controlled by system capabilities.
    hardware.facter.detected.bluetooth.enable = false;
  };
}
