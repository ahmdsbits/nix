{ self, ... }:{
  flake.modules.nixos.gui = { pkgs, ... }: {
    programs.nix-ld.libraries =
      (pkgs.appimageTools.defaultFhsEnvArgs.multiPkgs pkgs)
      ++ (pkgs.appimageTools.defaultFhsEnvArgs.targetPkgs pkgs)
      ++ (pkgs.steam-run.args.multiPkgs pkgs);

    home-manager.users.root.imports = [ self.modules.homeManager.gui ];
  };
}
