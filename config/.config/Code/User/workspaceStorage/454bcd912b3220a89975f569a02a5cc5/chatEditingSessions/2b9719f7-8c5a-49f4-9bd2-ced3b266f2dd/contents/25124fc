{ config, lib, pkgs, ... }:
{
  programs.niri.enable = true;

  programs.dms-shell = {
    enable = true;

    systemd = {
      enable = true;
      restartIfChanged = true;
    };

    enableSystemMonitoring = true;
    enableVPN = true;
    enableDynamicTheming = true;
    enableAudioWavelength = true;
    enableCalendarEvents = true;
    enableClipboardPaste = true;
  };

  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  services.udisks2.enable = lib.mkForce true;

  services.flatpak.enable = true;
  services.openssh.enable = true;
}
