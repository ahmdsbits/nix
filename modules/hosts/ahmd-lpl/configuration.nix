{ self, ... }: {
  flake.modules.nixos.ahmd-lpl = { ... }: {
    home-manager.users.root.imports = [ self.modules.homeManager.ahmd-lpl ];
    networking.hostName = "ahmd-lpl";
    services.cloudflare-warp.enable = true;
  };
}
