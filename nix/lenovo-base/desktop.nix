
{ ... }:

{
  # Desktop environment
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  # Keyboard
  services.xserver.xkb = {
    layout = "us";
    options = "ctrl:nocaps";
  };

  # Printing
  services.printing.enable = true;

  # PCCard (Yubikey)
  services.pcscd.enable = true;

  # Audio
  services.pulseaudio.enable = false;
  security.rtkit.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    alsa.support32Bit = true;
    pulse.enable = true;
  };

  # Browser
  programs.firefox = {
    enable = true;
    policies = {
      DNSOverHTTPS = {
        Enabled = false;
        Locked = true;
      };
    };
  };

  # GNOME preferences
  programs.dconf = {
    enable = true;
    profiles.user.databases = [
      {
        settings = {
          "org/gnome/desktop/input-sources" = {
            xkb-options = [ "ctrl:nocaps" ];
          };

          "org/gnome/Console" = {
            use-system-font = false;
            custom-font = "Adwaita Mono 24";
            theme = "night";
            audible-bell = false;
            visual-bell = false;
            ignore-scrollback-limit = true;
            restore-window-size = true;
            last-window-maximised = true;
            transparency = false;
            software-flow-control = false;
          };

          "org/gnome/desktop/interface" = {
            cursor-blink = false;
          };

          # Global keyboard shortcuts
          "org/gnome/settings-daemon/plugins/media-keys" = {
            custom-keybindings = [
              "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/terminal/"
              "/org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/firefox/"
            ];
          };

          "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/terminal" = {
            name = "Launch Terminal";
            command = "kgx";
            binding = "<Alt>u";
          };

          "org/gnome/settings-daemon/plugins/media-keys/custom-keybindings/firefox" = {
            name = "Launch Firefox";
            command = "firefox";
            binding = "<Alt>c";
          };
        };
      }
    ];
  };
}
