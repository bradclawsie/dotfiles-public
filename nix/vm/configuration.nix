
{ pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./nono.nix
  ];

  # Boot
  boot.loader.grub = {
    enable = true;
    device = "/dev/vda";
    extraConfig = ''
      serial --unit=0 --speed=115200
      terminal_input serial
      terminal_output serial
    '';
  };

  boot.kernelParams = [
    "console=ttyS0,115200n8"
  ];

  # Networking
  networking.hostName = "dev";
  networking.useDHCP = true;
  networking.firewall.enable = true;
  # Allow one port to be open for web dev debugging.
  # Apps in vm must bind to 0.0.0.0:8080 .
  networking.firewall.allowedTCPPorts = [ 8080 ];
  
  # Locale
  time.timeZone = "America/Chicago";
  i18n.defaultLocale = "en_US.UTF-8";

  # SSH
  services.openssh = {
    enable = true;
    settings = {
      PermitRootLogin = "no";
      PubkeyAuthentication = true;
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
    };
  };

  users.users.brad.openssh.authorizedKeys.keys = [
    "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIA7Mqsz1cskf1YRWaMiZUZ8226xWjyXSrFVJPREXsX70 brad@b7j0c.org"
  ];

  # User
  users.users.brad = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    shell = pkgs.fish;
  };

  # Programs
  nixpkgs.config.allowUnfree = true;

  programs.fish.enable = true;
  programs.git.enable = true;
  programs.tmux.enable = true;
  programs.nix-ld.enable = true;
  
  environment.variables.EDITOR = "emacs";

  environment.systemPackages = with pkgs; [
    # General utilities
    bubblewrap
    curl
    wget
    keychain
    ripgrep
    sqlite

    # Nix related
    deadnix
    nixfmt
    statix

    # AI
    antigravity-cli
    codex
    openspec
    # nono is included via nono.nix

    # Git
    delta

    # Emacs and its extensions
    ((emacsPackagesFor emacs-nox).emacsWithPackages (epkgs: [
      epkgs.magit
      epkgs.eat
      epkgs.markdown-mode
      epkgs.nix-mode
      (epkgs.treesit-grammars.with-grammars (grammars: [
        grammars.tree-sitter-rust
      ]))
    ]))

    # Rust toolchain
    cargo
    rustc
    rust-analyzer
    rustfmt
    clippy
    topcoat-cli

    # Native compilation tools
    gcc
    gnumake
    pkg-config
  ];

  # Compressed RAM-based swap
  zramSwap.enable = true;

  # Original installation version
  system.stateVersion = "26.11";
}
