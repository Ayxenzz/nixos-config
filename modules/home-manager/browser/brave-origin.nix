{ pkgs, ... }:

{
  programs.chromium = {
    enable = true;
    package = pkgs.brave-origin;

    commandLineArgs = [
      "--ozone-platform-hint=auto"
    ];
  };
}
