{ ... }:

{
  services.openssh = {
    enable = true;
    openFirewall = false;

    # Persistent SSH host identity
    hostKeys = [
      {
        bits = 3072;
        path = "/etc/ssh/ssh_host_rsa_key";
        type = "rsa";
      }
      {
        bits = 256;
        path = "/etc/ssh/ssh_host_ecdsa_key";
        type = "ecdsa";
      }
      {
        path = "/etc/ssh/ssh_host_ed25519_key";
        type = "ed25519";
      }
      {
        path = "/etc/ssh/ssh_host_mldsa44_ed25519_key";
        type = "mldsa44-ed25519";
      }
    ];

    extraConfig = ''
      Match User git,vault
        PermitTTY no
        DisableForwarding yes
        PermitUserRC no
      Match all
    '';

    settings = {
      # Authentication
      PermitRootLogin = "no";
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PubkeyAuthentication = true;
      PermitEmptyPasswords = false;

      # Authorized users
      AllowUsers = [ "brad" "git" "vault" ];

      # Authentication limits
      MaxAuthTries = 3;
      LoginGraceTime = 30;

      # Disable forwarding
      AllowAgentForwarding = false;
      AllowTcpForwarding = false;
      AllowStreamLocalForwarding = false;
      X11Forwarding = false;
      PermitTunnel = "no";

      # Miscellaneous
      PermitUserEnvironment = false;
      LogLevel = "VERBOSE";
    };
  };
}
