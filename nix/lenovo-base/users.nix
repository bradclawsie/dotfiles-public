
{ pkgs, ... }:

{
  programs.fish.enable = true;

  users.users.brad = {
    isNormalUser = true;
    description = "Brad Clawsie";
    shell = pkgs.fish;

    extraGroups = [
      "networkmanager"
      "wheel"
      "libvirtd"
      "kvm"
    ];
  };
}
