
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

  # Power Management for System76 only
  hardware.system76.enableAll = true;
  services.power-profiles-daemon.enable = false;

  # Trackpad - ensure libinput is enabled for touchpad gestures and two-finger scrolling
  services.libinput = {
    enable = true;
    touchpad = {
      tapping = true;
      naturalScrolling = true; # Optional: set to false for traditional scrolling
      scrollMethod = "twofinger";
    };
  };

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
