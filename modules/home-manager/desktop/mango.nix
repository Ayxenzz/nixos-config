{ config, inputs, ... }:

{
  imports = [
    inputs.mango.hmModules.mango
  ];

  wayland.windowManager.mango.enable = true;

  xdg.configFile."mango" = {
    source = config.lib.file.mkOutOfStoreSymlink
      "/home/ban/nixos-dotfiles/config/mango/";

    recursive = true;
  };
}
