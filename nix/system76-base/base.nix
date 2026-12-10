
{ pkgs, ... }:

let
  local = import ./local.nix;
in
{
  # Boot
  boot.loader = {
    systemd-boot.enable = true;
    efi.canTouchEfiVariables = true;
  };

  boot.kernelPackages = pkgs.linuxPackages_latest;

  # System76 power management
  hardware.system76.enableAll = true;
  services.power-profiles-daemon.enable = false;

  # Touchpad
  services.libinput = {
    enable = true;

    touchpad = {
      tapping = true;
      naturalScrolling = true;
      scrollMethod = "twofinger";
    };
  };

  # Prevent legacy pointing-device interference after suspend.
  # https://github.com/NixOS/nixpkgs/issues/551770
  boot.blacklistedKernelModules = [ "psmouse" ];

  # Networking
  networking.networkmanager.enable = true;
  networking.firewall.enable = true;
  networking.hosts = local.hosts or {};

  # Locale
  time.timeZone = "America/Chicago";
  i18n.defaultLocale = "en_US.UTF-8";

  # Package policy
  nixpkgs.config.allowUnfree = true;
}
