{ pkgs, ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./networking.nix
    ./users.nix
    ./journald.nix
    ./maintenance.nix
    ./services/ssh.nix
    ./services/caddy.nix
    ./services/cgit.nix
  ];

  # Boot
  boot.loader.grub.enable = true;
  boot.loader.grub.device = "/dev/vda";

  # Swap
  swapDevices = [
    {
      device = "/swapfile";
      size = 2048;
    }
  ];

  # Localization
  time.timeZone = "America/Chicago";
  i18n.defaultLocale = "en_US.UTF-8";

  # System packages
  environment.systemPackages = with pkgs; [
    delta
    emacs-nox
    keychain
    ripgrep
    rsync
    wget
  ];

  programs.mtr.enable = true;

  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = true;
  };

  system.stateVersion = "26.11";
}
