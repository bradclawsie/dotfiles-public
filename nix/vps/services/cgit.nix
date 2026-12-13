{ pkgs, ... }:

{
  users.groups.cgit = {};

  users.users.cgit = {
    isSystemUser = true;
    description = "Read-only Git web interface";
    group = "cgit";
  };

  services.fcgiwrap.instances.cgit = {
    process = {
      user = "cgit";
      group = "cgit";
      prefork = 1;
    };

    socket = {
      type = "unix";
      address = "/run/fcgiwrap-cgit.sock";
      user = "cgit";
      group = "caddy";
      mode = "0660";
    };
  };

  systemd.services.fcgiwrap-cgit.serviceConfig = {
    # Privilege restrictions
    NoNewPrivileges = true;
    CapabilityBoundingSet = "";
    AmbientCapabilities = "";

    # Filesystem protection
    ProtectSystem = "strict";
    ProtectHome = true;
    ReadOnlyPaths = [ "/srv/git" ];

    InaccessiblePaths = [
      "-/srv/git/notes"
      "-/srv/git/pass"
      "-/srv/git/xylabs"
    ];

    # Kernel protection
    ProtectKernelTunables = true;
    ProtectKernelModules = true;
    ProtectKernelLogs = true;
    ProtectControlGroups = true;
    ProtectClock = true;

    # Process isolation
    PrivateTmp = true;
    PrivateDevices = true;
    RestrictSUIDSGID = true;
    RestrictNamespaces = true;
    RestrictAddressFamilies = [ "AF_UNIX" ];

    # Logging
    StandardOutput = "journal";
    StandardError = "journal";
  };

  environment.systemPackages = [ pkgs.cgit ];

  environment.etc."cgitrc".text = ''
    root-title=b7j0c.org
    root-desc=Personal Git repositories

    css=/cgit.css
    logo=/cgit.png
    favicon=/favicon.ico
    virtual-root=/

    cache-size=0
    enable-http-clone=1
    enable-index-links=1
    enable-commit-graph=1
    enable-git-config=0
    enable-filter-overrides=0

    clone-url=https://git.b7j0c.org/$CGIT_REPO_URL

    repo.url=dotfiles-public
    repo.path=/srv/git/dotfiles-public
    repo.desc=Public dotfiles

    repo.url=r100
    repo.path=/srv/git/r100
    repo.desc=100 Rust exercises

    repo.url=awsv4-cpp
    repo.path=/srv/git/awsv4-cpp
    repo.desc=AWS Signature Version 4 implementation in C++

    repo.url=Hash-Consistent
    repo.path=/srv/git/Hash-Consistent
    repo.desc=Raku implementation of a consistent hash

    repo.url=Subsets-Common
    repo.path=/srv/git/Subsets-Common
    repo.desc=Useful Raku subsets

    repo.url=Net-IP-Parse
    repo.path=/srv/git/Net-IP-Parse
    repo.desc=IPv4 and v6 types for Raku

    repo.url=Webservice-AWS-Auth-V4
    repo.path=/srv/git/Webservice-AWS-Auth-V4
    repo.desc=AWS V4 authentication in Raku

    repo.url=Lang-Go-Mod
    repo.path=/srv/git/Lang-Go-Mod
    repo.desc=Parse Go .mod files in Perl
  '';
}
