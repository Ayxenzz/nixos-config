{ ... }:

{
  users.users.ban = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
  };
}
