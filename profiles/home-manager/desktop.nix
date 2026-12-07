{ ... }:

{
  imports = [
    ../../modules/home-manager/shell/bash.nix
    ../../modules/home-manager/terminal/default.nix
    ../../modules/home-manager/packages/default.nix
    ../../modules/home-manager/desktop/mango.nix
    ../../modules/home-manager/desktop/fuzzel.nix
    ../../modules/home-manager/browser/firefox.nix
    ../../modules/home-manager/browser/brave-origin.nix
  ];
}

