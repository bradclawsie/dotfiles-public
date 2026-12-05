
{ ... }:

let
  local = import ./local.nix;
in
{
  services.nextdns = {
    enable = true;

    arguments = [
      "-config" local.nextdnsProfile
      "-cache-size" "10MB"
      "-report-client-info"
      "-auto-activate"
    ];
  };
}
