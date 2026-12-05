
{ pkgs, ... }:

{
  virtualisation.libvirtd = {
    enable = true;
    qemu.runAsRoot = false;
  };

  programs.virt-manager.enable = false;

  environment.variables.LIBVIRT_DEFAULT_URI = "qemu:///system";

  environment.systemPackages = with pkgs; [
    libvirt
    virt-manager
  ];
}
