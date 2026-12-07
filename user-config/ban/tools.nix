{ pkgs, osConfig, ... }:

{
  home.packages = with pkgs; [
    git
    vim
    btop
    unzip
    tree
  ];

  programs.bash = {
    enable = true;

    shellAliases = {
      nrsfc = "sudo nixos-rebuild switch --flake ${osConfig.mySystem.configDirectory}#nixos";
    };
  };
}
