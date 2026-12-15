{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    nono
  ];

  systemd.services.nono-profiles = {
    description = "Install missing nono agent profiles";

    wantedBy = [ "multi-user.target" ];
    wants = [ "network-online.target" ];
    after = [ "network-online.target" ];

    serviceConfig = {
      Type = "oneshot";
      User = "brad";
      RemainAfterExit = true;
    };

    environment = {
      HOME = config.users.users.brad.home;
    };

    script = ''
      for profile in nolabs-ai/codex nolabs-ai/antigravity; do
        if ${pkgs.nono}/bin/nono profile show "$profile" >/dev/null 2>&1; then
          echo "Profile $profile already installed"
        else
          echo "Installing profile $profile"
          ${pkgs.nono}/bin/nono pull "$profile"
        fi
      done
    '';
  };

  programs.fish.shellAliases = {
    ncodex = "nono run --profile nolabs-ai/codex --allow-cwd -- codex";
    nagy = "nono run --profile nolabs-ai/antigravity --allow-cwd -- agy";
  };
}
