{ lib, ... }:

let
  userRegistry = import ./registry.nix;

  enabledUsers = lib.filterAttrs
    (_: user: user.enable)
    userRegistry;
in
{
  users.users = lib.mapAttrs
    (_: user: {
      isNormalUser = true;
      extraGroups = user.groups;
    })
    enabledUsers;
  home-manager.users = lib.mapAttrs
    (username: user: {
      imports = [
        ./${username}/home.nix
        ../profiles/home-manager/${user.homeProfile}.nix
      ];

      _module.args.username = username;
    })
    enabledUsers;
}
