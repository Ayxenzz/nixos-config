{
  flake.modules.nixos.oomd = {
    systemd.oomd.enable = true;

    # Monitor application workloads independently of login sessions.
    systemd.user.units."app.slice" = {
      overrideStrategy = "asDropin";

      text = ''
        [Slice]
        ManagedOOMMemoryPressure=kill
      '';
    };
  };
}
