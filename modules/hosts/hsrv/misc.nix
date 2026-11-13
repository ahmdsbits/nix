{
  flake.modules.nixos.hsrv = {
    services.scx-loader = {
      enable = true;
      config = {
        default_sched = "scx_bpfland";
        scheds.scx_bpfland = {
          auto_mode = [ "-s" "20000" "-S" ];
        };
      };
    };
  };
}
