{ pkgs, inputs, ... }:

{
  imports = [
    inputs.mango.hmModules.mango
  ];

  # Desktop compositor
  wayland.windowManager.mango.enable = true;

  xdg.configFile."mango" = {
    source = ../../config/mango;
    recursive = true;
  };

  # Terminal emulator
  programs.alacritty.enable = true;

  # Application launcher
  programs.fuzzel = {
    enable = true;

    settings.main = {
      # Launch applications in independent systemd scopes.
      launch-prefix = "systemd-run --user --scope --";
    };
  };

  # Firefox
  programs.firefox = {
    enable = true;

    profiles.default = {
      id = 0;
      name = "default";
      path = "rzx7kzj1.default";
      isDefault = true;

      settings = {
        "browser.tabs.unloadOnLowMemory" = true;
        "browser.low_commit_space_threshold_mb" = 400;
        "browser.cache.disk.enable" = false;
        "browser.cache.memory.enable" = true;
        "browser.cache.memory.capacity" = 131072;
        "browser.sessionstore.interval" = 60000;
        "dom.ipc.processCount" = 4;
        "media.ffmpeg.vaapi.enabled" = true;
        "gfx.webrender.all" = true;
      };
    };
  };

  home.sessionVariables = {
    MOZ_ENABLE_WAYLAND = "1";
  };

  # Brave Origin
  programs.chromium = {
    enable = true;
    package = pkgs.brave-origin;

    commandLineArgs = [
      "--ozone-platform-hint=auto"
    ];
  };
}
