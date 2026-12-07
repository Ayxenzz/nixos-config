{ ... }:

{

  # ZRAM
  zramSwap = {
    enable = true;
    algorithm = "zstd";
    memoryPercent = 100;
    priority = 100;
  };

  # Use tmpfs for tmp files
  boot.tmp = {
    useTmpfs = true;
    tmpfsSize = "25%";
  };

  # Early Out Of Memory daemon
  services.earlyoom = {
    enable = true;
    freeMemThreshold = 5;
    freeSwapThreshold = 10;
  };

  # Kernel memory management
  boot.kernel.sysctl = {
    "vm.swappiness" = 150;
    "vm.page-cluster" = 0;
  };

}
