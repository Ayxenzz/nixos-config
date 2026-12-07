{ pkgs, ... }:

{
  home.packages = with pkgs; [
    vim
    btop
    unzip
    tree
  ];
}
