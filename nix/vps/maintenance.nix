{ ... }:

{
  # Collect obsolete store objects and old generations.
  nix.gc = {
    automatic = true;
    dates = "Sun 03:00";
    options = "--delete-older-than 30d";
  };

  # Deduplicate identical files in the Nix store.
  nix.optimise = {
    automatic = true;
    dates = [ "Wed 03:00" ];
  };

  # Production upgrades are deliberately initiated.
  system.autoUpgrade.enable = false;
}
