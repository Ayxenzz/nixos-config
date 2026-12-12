{
  flake.modules.nixos.zram = {
    zramSwap = {
      enable = true;
      memoryPercent = 100;
      priority = 100;
    };

    boot.kernel.sysctl = {
      "vm.swappiness" = 150;
      "vm.page-cluster" = 0;
    };
  };
}
