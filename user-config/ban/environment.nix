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
        # Allow Firefox to unload inactive tabs under memory pressure.
        "browser.tabs.unloadOnLowMemory" = true;

        # Use a higher low-memory threshold for memory-constrained systems.
        # Provisional tuning; Firefox defaults to 200 MiB.
        "browser.low_commit_space_threshold_mb" = 400;
      };
    };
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
