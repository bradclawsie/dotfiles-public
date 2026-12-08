
{ pkgs, ... }:

{
  programs.git.enable = true;
  programs.tmux.enable = true;

  programs.gnupg.agent = {
    enable = true;
    enableSSHSupport = false;
    pinentryPackage = pkgs.pinentry-curses;
  };

  environment.variables.EDITOR = "emacs";

  environment.systemPackages = with pkgs; [
    delta
    emacs-nox
    keychain
    nixfmt
    pass
    wget
  ];
}
