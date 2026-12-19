{ pkgs, ... }:

{
  programs.fish.enable = true;
  programs.git.enable = true;
  programs.tmux.enable = true;
  
  users.users.brad = {
    isNormalUser = true;
    extraGroups = [ "wheel" ];
    shell = pkgs.fish;
    
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAICKoYZhwWIGEQtg9eoRVOqTboXpjdSEb4Wu5trbCnD1J login"
    ];

    packages = with pkgs; [
      tree
    ];
  };

  users.groups.git = {};

  users.users.git = {
    isSystemUser = true;
    description = "Git Version Control";
    group = "git";

    home = "/home/git";
    createHome = true;
    homeMode = "0700";

    shell = "${pkgs.git}/bin/git-shell";

    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIA7Mqsz1cskf1YRWaMiZUZ8226xWjyXSrFVJPREXsX70 brad@b7j0c.org"
    ];
  };

  users.groups.vault = {};

  users.users.vault = {
    isSystemUser = true;
    group = "vault";

    home = "/home/vault";
    createHome = true;
    homeMode = "0700";

    shell = "${pkgs.git}/bin/git-shell";

    openssh.authorizedKeys.keys = [
      "restrict ssh-ed25519 ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIJbxWvYw1H7msBxo9NTQE3WmijtSPR8aDNjTzG6KqpmQ vault"
    ];
  };

  systemd.tmpfiles.rules = [
    "d /srv/git 0755 git git -"
  ];
}
