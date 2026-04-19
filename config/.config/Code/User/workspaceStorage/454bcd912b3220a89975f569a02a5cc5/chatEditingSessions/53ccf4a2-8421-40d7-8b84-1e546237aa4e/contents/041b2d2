{ config, pkgs, ... }:

{
  services.xserver.xkb = {
    layout = "us, ru";
    variant = "";
  };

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

  services.flatpak.enable = true;
  services.flatpak.remotes = [
    {
      name = "flathub";
      url = "https://flathub.org/repo/flathub.flatpakrepo";
    }
  ];
  services.flatpak.packages = [
    {
      remote = "flathub";
      package = "app.zen_browser.zen";
    }
  ];
}
}