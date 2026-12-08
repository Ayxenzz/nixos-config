{ pkgs, ... }:

{
  hardware.graphics.extraPackages = [
    pkgs.intel-media-driver
  ];
}
