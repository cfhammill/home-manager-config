{ inputs }:

let
  system = "x86_64-linux";
  pkgs = inputs.nixpkgs.legacyPackages.${system};

  wslModule = { ... }: {
    home.username = "chris";
    home.homeDirectory = "/home/chris";

    programs.ssh = {
      enable = true;
      extraConfig = ''
        Host *
          ServerAliveInterval 60
      '';
    };
  };

in
inputs.home-manager.lib.homeManagerConfiguration {
  inherit pkgs;

  modules = [
    ./common.nix
    wslModule
  ];
}
