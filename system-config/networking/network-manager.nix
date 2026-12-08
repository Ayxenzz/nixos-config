{ ... }:

{
  networking = {
    networkmanager.enable = true;

    # NetworkManager handles DHCP internally.
    dhcpcd.enable = false;
  };
}
