{
  flake.modules.nixos.tmpfs = {
    boot.tmp = {
      useTmpfs = true;
      tmpfsSize = "25%";
    };
  };
}
