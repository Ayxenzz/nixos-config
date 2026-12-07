{ lib, ... }:

{
  options.mySystem.configDirectory = lib.mkOption {
    type = lib.types.str;
    description = "Absolute path to the NixOS configuration repository.";
  };
}
