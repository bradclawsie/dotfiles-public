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
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIA7Mqsz1cskf1YRWaMiZUZ8226xWjyXSrFVJPREXsX70 brad@b7j0c.org"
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

  systemd.tmpfiles.rules = [
    "d /srv/git 0755 git git -"
  ];
}
