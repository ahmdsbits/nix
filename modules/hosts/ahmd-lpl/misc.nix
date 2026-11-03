{
  flake.modules.nixos.ahmd-lpl = {
      services.udev.extraRules = ''
        KERNEL=="hidraw*", SUBSYSTEM=="hidraw", ATTRS{serial}=="*vial:f64c2b3c*", MODE="0660", GROUP="users", TAG+="uaccess", TAG+="udev-acl"
        KERNEL=="hidraw*", SUBSYSTEM=="hidraw", MODE="0660", GROUP="dialout", TAG+="uaccess", TAG+="udev-acl"
      '';

      services.scx = {
        enable = true;
        scheduler = "scx_lavd";
        extraArgs = [ "--autopower" ];
      };
  };
}
