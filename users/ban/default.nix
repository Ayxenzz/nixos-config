{ ... }:

{
  users.users.ban = {
    isNormalUser = true;
    extraGroups = [
      # Allows user to use sudo
      "wheel"
    ];
  };
}
