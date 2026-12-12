{
  flake.modules.nixos.media =
    {
      config,
      lib,
      pkgs,
      ...
    }:

    let
      graphicsCards = config.hardware.facter.report.hardware.graphics_card or [ ];

      hasIntel = builtins.any (gpu: (gpu.vendor.hex or "") == "8086") graphicsCards;
    in
    {
      hardware.graphics.enable = true;

      hardware.graphics.extraPackages = lib.optional hasIntel pkgs.intel-media-driver;
    };
}
