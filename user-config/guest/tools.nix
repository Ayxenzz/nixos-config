{ pkgs, ... }:

{
  home.packages = with pkgs; [
    git
    vim
    btop
    unzip
    tree
  ];

  programs.bash.enable = true;
}
