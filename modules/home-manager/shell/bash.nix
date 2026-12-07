{ ... }:

{
  programs.bash = {
    enable = true;
    shellAliases = {
      nrsfc = "sudo nixos-rebuild switch --flake ~/nixos-dotfiles#nixos";
    };
  };
}
