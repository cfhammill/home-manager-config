{ pkgs, ... }:

{
  home.stateVersion = "25.11";

  programs.home-manager.enable = true;

  programs.emacs = {
    enable = true;
    extraPackages = epkgs: with epkgs; [
      elpy
      dhall-mode
      ess
      nix-mode
      use-package
      magit
    ];
  };

  programs.git = {
    enable = true;
    lfs.enable = true;
    settings.user.name = "Chris Hammill";
    settings.user.email = "cfhammill@gmail.com";
  };

  programs.ssh = {
    enable = true;
    enableDefaultConfig = false;
    matchBlocks."*" = {
      serverAliveInterval = 60;
      forwardAgent = false;
      addKeysToAgent = "12h";
    };
  };

  services.ssh-agent.enable = true;

  programs.tmux = {
    enable = true;
    historyLimit = 200000;
    shortcut = "t";
  };

  programs.bash = {
    enable = true;
    profileExtra = ''
    # Multi-user Nix (daemon install)
    if [ -e /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh ]; then
      . /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
    # Single-user Nix
    elif [ -e "$HOME/.nix-profile/etc/profile.d/nix.sh" ]; then
      . "$HOME/.nix-profile/etc/profile.d/nix.sh"
    fi'';

    initExtra = ''
    # Make interactive non-login shells resilient too.
    if ! command -v nix >/dev/null 2>&1; then
      if [ -e /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh ]; then
        . /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
      elif [ -e "$HOME/.nix-profile/etc/profile.d/nix.sh" ]; then
        . "$HOME/.nix-profile/etc/profile.d/nix.sh"
      fi
    fi'';
  };

  services.podman.enable = true;

  home.packages = with pkgs; [
    git
    ripgrep
    fd
    jq
    tree
    htop
    sops
    nmap
    curl
    sshfs
    nixfmt-rfc-style
    age
  ];

  home.sessionPath = [ "$HOME/.local/bin" ];
}
