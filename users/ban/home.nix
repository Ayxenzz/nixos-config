{ username, ... }:

{
  imports = [
    ../../profiles/home-manager/desktop.nix
  ];

  home.username = username;
  home.homeDirectory = "/home/${username}";
  home.stateVersion = "26.05";
}
