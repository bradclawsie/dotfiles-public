
{ ... }:

{
  imports = [
    ./hardware-configuration.nix
    ./base.nix
    ./desktop.nix
    ./users.nix
    ./packages.nix
    ./virtualisation.nix
    ./nextdns.nix
  ];

  networking.hostName = "nixos";

  # Preserve the version from the original installation.
  # Do not change this when upgrading NixOS.
  system.stateVersion = "26.11";
}
