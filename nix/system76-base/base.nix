
{ pkgs, ... }:

let
  local = import ./local.nix;
in
{
  # Boot
  boot.loader = {
    systemd-boot.enable = true;
    efi.canTouchEfiVariables = true;
  };

  boot.kernelPackages = pkgs.linuxPackages_latest;

  # System76 power management
  hardware.system76.enableAll = true;
  services.power-profiles-daemon.enable = false;

  # Touchpad
  services.libinput = {
    enable = true;

    touchpad = {
      tapping = true;
      naturalScrolling = true;
      scrollMethod = "twofinger";
    };
  };

  # Lemur Pro (lemp14) touchpad resume workaround.
  systemd.services.touchpad-reset = {
    description = "Reset Lemur Pro touchpad";

    serviceConfig.Type = "oneshot";

    script = ''
      set -e

      driver=/sys/bus/i2c/drivers/i2c_hid_acpi
      device=i2c-FTCS1000:01

      if [ -e "$driver/$device" ]; then
        echo "Resetting touchpad"
        echo -n "$device" > "$driver/unbind"
        sleep 1
        echo -n "$device" > "$driver/bind"
        echo "Touchpad reset completed"
      fi
    '';
  };

  # Schedule the touchpad reset asynchronously after resume,
  # allowing the kernel and graphical session to recover first.
  powerManagement.resumeCommands = ''
    ${pkgs.systemd}/bin/systemd-run \
      --unit=touchpad-reset-delay \
      --on-active=10s \
      ${pkgs.systemd}/bin/systemctl start touchpad-reset.service
  '';

  # Networking
  networking.networkmanager.enable = true;
  networking.firewall.enable = true;
  networking.hosts = local.hosts or {};

  # Locale
  time.timeZone = "America/Chicago";
  i18n.defaultLocale = "en_US.UTF-8";

  # Package policy
  nixpkgs.config.allowUnfree = true;
}
