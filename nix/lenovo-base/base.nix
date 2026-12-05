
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
