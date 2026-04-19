{ config, pkgs, ... }:

{
  imports =
    [ 
      /etc/nixos/hardware-configuration.nix
      ./nix/system.nix
    ];

  environment.systemPackages = with pkgs; [
	wget
	curl
	git
	micro
	btop
	fastfetch
	kitty
	alacritty
	vscode
	obsidian
	firefox
  ];
	
  programs.niri.enable = true;
	programs.dms-shell = {
	  enable = true;
	
	  systemd = {
	    enable = true;             # Systemd service for auto-start
	    restartIfChanged = true;   # Auto-restart dms.service when dms-shell changes
	  };
	  
	  enableSystemMonitoring = true;     # System monitoring widgets (dgop)
	  enableVPN = true;                  # VPN management widget
	  enableDynamicTheming = true;       # Wallpaper-based theming (matugen)
	  enableAudioWavelength = true;      # Audio visualizer (cava)
	  enableCalendarEvents = true;       # Calendar integration (khal)
	  enableClipboardPaste = true;       # Pasting from the clipboard history (wtype)
	};

	services.displayManager.gdm.enable = true;
	services.desktopManager.gnome.enable = true;

	services.flatpak.enable = true;	

  

  system.stateVersion = "25.11";

}
