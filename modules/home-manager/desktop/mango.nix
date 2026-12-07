{ config, inputs, osConfig, ... }:

{
  imports = [
    inputs.mango.hmModules.mango
  ];

  wayland.windowManager.mango.enable = true;

  xdg.configFile."mango" = {
    source = config.lib.file.mkOutOfStoreSymlink
      "${osConfig.mySystem.configDirectory}/config/mango/";

    recursive = true;
  };
}
