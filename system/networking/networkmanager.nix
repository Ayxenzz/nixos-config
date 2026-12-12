{
  flake.modules.nixos.networkmanager =
    { lib, ... }:
    {
      networking = {
        networkmanager.enable = true;

        # NetworkManager handles DHCP internally.
        dhcpcd.enable = false;

        # Override the upstream default while allowing host overrides.
        modemmanager.enable = lib.mkOverride 900 false;
      };
    };
}
