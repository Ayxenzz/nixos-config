{ osConfig, ... }:

{
  programs.bash = {
    enable = true;
    shellAliases = {
      nrsfc = "sudo nixos-rebuild switch --flake ${osConfig.mySystem.configDirectory}#nixos";
    };
  };
}
