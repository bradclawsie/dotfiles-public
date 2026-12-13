{ ... }:

{
  networking = {
    hostName = "b7j0c";

    networkmanager.enable = true;

    firewall = {
      enable = true;
      allowedTCPPorts = [ 22 80 443 ];
      allowedUDPPorts = [ 443 ];
    };
  };
}
